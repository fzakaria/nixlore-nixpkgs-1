From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] xen: fully remove qemu-traditional
Date: Sun, 11 Aug 2024 17:00:01 +0000
Message-ID: <333948.patch.5facf7887fbd@nixpkgs.nixlore.dev>
In-Reply-To: <333948@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948/commits/5facf7887fbdb5255bacb87e7ba2b2be9d94c99e
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were still building some minor parts of qemu-traditional by not
disabling it explicitly.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/applications/virtualization/xen/generic/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index 98f6cb785b4d..a59c2f5aea06 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -329,7 +329,10 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.lists.optional (lib.strings.versionOlder version "4.19") systemdMinimal;
 
   configureFlags =
-    [ "--enable-systemd" ]
+    [
+      "--enable-systemd"
+      "--disable-qemu-traditional"
+    ]
     ++ lib.lists.optional (!withInternalQEMU) "--with-system-qemu"
 
     ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios}/share/seabios"
