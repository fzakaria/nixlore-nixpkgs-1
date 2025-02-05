From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustc: use more complete meta.platforms list when doing cross compilation
Date: Wed, 05 Feb 2025 18:34:45 +0000
Message-ID: <379671.patch.4c535f670817@nixpkgs.nixlore.dev>
In-Reply-To: <379671@nixpkgs.nixlore.dev>
References: <379671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379671/commits/4c535f6708172652e8944417ba8b0a54de6ae835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index d7a1ee625f9c..02182755b266 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -417,7 +417,12 @@ stdenv.mkDerivation (finalAttrs: {
       licenses.mit
       licenses.asl20
     ];
-    platforms = rustc.tier1TargetPlatforms;
+    # if we do cross compilation, we can target platforms with no host compiler support, too
+    platforms =
+      if (stdenv.buildPlatform != stdenv.hostPlatform) then
+        rustc.targetPlatforms
+      else
+        rustc.tier1TargetPlatforms;
     # If rustc can't target a platform, we also can't build rustc for
     # that platform.
     badPlatforms = rustc.badTargetPlatforms;
