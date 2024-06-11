From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] flatpak: add version test
Date: Tue, 11 Jun 2024 23:33:23 +0000
Message-ID: <319161.patch.ceb3b7ee2672@nixpkgs.nixlore.dev>
In-Reply-To: <319161@nixpkgs.nixlore.dev>
References: <319161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319161/commits/ceb3b7ee267279a3c73a14b29b08c6b03fbe4040
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 50b8dcc592c4..1f0a88f51f58 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -37,6 +37,7 @@
   desktop-file-utils,
   gtk3,
   fuse3,
+  testers,
   nixosTests,
   xz,
   zstd,
@@ -211,6 +212,8 @@ stdenv.mkDerivation (finalAttrs: {
         ${finalAttrs.finalPackage}/libexec/flatpak-validate-icon --sandbox 512 512 ${../../../applications/audio/zynaddsubfx/ZynLogo.svg} > "$out"
         grep format=svg "$out"
       '';
+
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
     };
   };
 
