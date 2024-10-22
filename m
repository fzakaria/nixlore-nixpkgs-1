From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] guestfs-tools: add updateScript
Date: Tue, 22 Oct 2024 08:57:58 +0000
Message-ID: <350431.patch.ad3f44d15cca@nixpkgs.nixlore.dev>
In-Reply-To: <350431@nixpkgs.nixlore.dev>
References: <350431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350431/commits/ad3f44d15ccab7eabd2b12e3d3e6b2438440d1f0
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/guestfs-tools/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
index d4dc23b93340..ad39b4ec8414 100644
--- a/pkgs/tools/virtualization/guestfs-tools/default.nix
+++ b/pkgs/tools/virtualization/guestfs-tools/default.nix
@@ -25,6 +25,7 @@
 , pkg-config
 , qemu
 , xz
+, gitUpdater
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -105,6 +106,12 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [ hivex libintl-perl libguestfs-with-appliance ]}
   '';
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/libguestfs/guestfs-tools";
+    rev-prefix = "v";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Extra tools for accessing and modifying virtual machine disk images";
     license = with lib.licenses; [ gpl2Plus lgpl21Plus ];
