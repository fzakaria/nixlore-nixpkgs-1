From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] xen: simplify make flags.
Date: Sun, 11 Aug 2024 17:00:05 +0000
Message-ID: <333948.patch.4dd8450a2237@nixpkgs.nixlore.dev>
In-Reply-To: <333948@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948/commits/4dd8450a22371b4ccc10793047a58fab7f9829c7
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XEN_EXTFILES_URL wasn't working back when this override did anything,
and now we bypass it entirely. The LD variable was rewritten to use
lib.meta.getExe.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/applications/virtualization/xen/generic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index a403cf1569cb..e73198e83385 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -310,6 +310,7 @@ let
     name = "efi-binutils";
     configureFlags = oldAttrs.configureFlags ++ [ "--enable-targets=x86_64-pep" ];
     doInstallCheck = false; # We get a spurious failure otherwise, due to a host/target mismatch.
+    meta.mainProgram = "ld"; # We only really care for `ld`.
   });
 in
 
@@ -405,14 +406,13 @@ stdenv.mkDerivation (finalAttrs: {
     [
       "PREFIX=$(out)"
       "CONFIG_DIR=/etc"
-      "XEN_EXTFILES_URL=\\$(XEN_ROOT)/xen_ext_files"
       "XEN_SCRIPT_DIR=$(CONFIG_DIR)/xen/scripts"
       "BASH_COMPLETION_DIR=$(PREFIX)/share/bash-completion/completions"
     ]
     ++ lib.lists.optionals withEFI [
       "EFI_VENDOR=${efiVendor}"
       "INSTALL_EFI_STRIP=1"
-      "LD=${efiBinutils}/bin/ld" # See the comment in the efiBinutils definition above.
+      "LD=${lib.meta.getExe efiBinutils}" # See the comment in the efiBinutils definition above.
     ]
     # These flags set the CONFIG_* options in /boot/xen.config
     # and define if the default policy file is built. However,
