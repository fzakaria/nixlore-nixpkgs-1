From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/41] Add todo mentioning mschwaig's signing/verification reproducibility process
Date: Mon, 11 Dec 2023 15:09:18 +0000
Message-ID: <273567.patch.8c5632c416eb@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/8c5632c416ebb728204f1019763bdfdcdb5de617
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 8fad0eaa0e4b..c8f516739fb6 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -320,6 +320,8 @@ let
       ''${MODULES[@]}
     cp ${grubPkgs.grub2_efi}/share/grub/unicode.pf2 $out/EFI/boot/
 
+    # TODO: split building and signing into separate derivations, and
+    # wrap the signing derivation in one that verifies the signature.
     ${if (config.secureboot.signingCertificate == null) then ''
         cp grub-unsigned.efi $bootefi_path
       '' else ''
@@ -330,8 +332,6 @@ let
           ${optionalString (config.secureboot.privateKeyFile != null) "--key ${config.secureboot.privateKeyFile}"} \
           grub-unsigned.efi
         cp ${config.secureboot.shim} $bootefi_path
-        chmod u+w $bootefi_path
-        echo foo >> $bootefi_path
         set +x
     ''}
 
