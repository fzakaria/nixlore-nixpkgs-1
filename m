From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] quickjs-ng: 0.6.1 -> 0.8.0
Date: Thu, 15 May 2025 23:20:10 +0000
Message-ID: <407473.patch.f367c55fa998@nixpkgs.nixlore.dev>
In-Reply-To: <407473@nixpkgs.nixlore.dev>
References: <407473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407473/commits/f367c55fa9987b1cc4717282a39ac9270b418857
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62a4163e2f0ee6f3597b03dc5ba985d9a240f510)
---
 pkgs/by-name/qu/quickjs-ng/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/quickjs-ng/package.nix b/pkgs/by-name/qu/quickjs-ng/package.nix
index 92c0aaa57b52..f2e9aa0646c8 100644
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
