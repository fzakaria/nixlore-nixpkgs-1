From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xtensor: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:04:33 +0000
Message-ID: <601249.patch.cf1744973882@nixpkgs.nixlore.dev>
In-Reply-To: <601249@nixpkgs.nixlore.dev>
References: <601249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601249/commits/cf17449738825f168052bfcdd7d9544cb883ce6a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtensor/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xtensor/package.nix b/pkgs/by-name/xt/xtensor/package.nix
index 4216778aaa38..e2d398ddba63 100644
--- a/pkgs/by-name/xt/xtensor/package.nix
+++ b/pkgs/by-name/xt/xtensor/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-W8W1PX+A4i3BOCqmX/k7dY+/YPmzw6wu6C+4l7x2LkE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
   ];
@@ -40,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  nativeCheckInputs = [
+  checkInputs = [
     doctest
   ];
   checkTarget = "xtest";
