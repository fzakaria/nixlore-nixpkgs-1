From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickjs-ng: 0.6.1 -> 0.8.0
Date: Sun, 23 Feb 2025 01:57:47 +0000
Message-ID: <384400.patch.62a4163e2f0e@nixpkgs.nixlore.dev>
In-Reply-To: <384400@nixpkgs.nixlore.dev>
References: <384400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384400/commits/62a4163e2f0ee6f3597b03dc5ba985d9a240f510
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickjs-ng/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/quickjs-ng/package.nix b/pkgs/by-name/qu/quickjs-ng/package.nix
index 7d28da1262d0..3f7adae93363 100644
--- a/pkgs/by-name/qu/quickjs-ng/package.nix
+++ b/pkgs/by-name/qu/quickjs-ng/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quickjs-ng";
-  version = "0.6.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "quickjs-ng";
     repo = "quickjs";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-7IAkmlzgiPVd8yRv7LU5a7HWCB+eQk1Ur1KwZupwty0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o0Cpy+20EqNdNENaYlasJcKIGU7W4RYBcTMsQwFTUNc=";
   };
 
   outputs = [
@@ -45,13 +45,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   postBuild = ''
-    pushd ../doc
+    pushd ../docs
     makeinfo *texi
     popd
   '';
 
   postInstall = ''
-    pushd ../doc
+    pushd ../docs
     install -Dm644 -t ''${!outputInfo}/share/info *info
     popd
   '';
