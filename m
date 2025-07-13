From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fennel-ls: 0.1.3 -> 0.2.1
Date: Sun, 13 Jul 2025 19:27:39 +0000
Message-ID: <424893.patch.62dc6e6893dd@nixpkgs.nixlore.dev>
In-Reply-To: <424893@nixpkgs.nixlore.dev>
References: <424893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424893/commits/62dc6e6893dd2ec52bd835a1da925eba6b4ee040
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fennel-ls/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fennel-ls/package.nix b/pkgs/by-name/fe/fennel-ls/package.nix
index 0ee7299c86f1..c2aae5dc7604 100644
--- a/pkgs/by-name/fe/fennel-ls/package.nix
+++ b/pkgs/by-name/fe/fennel-ls/package.nix
@@ -4,21 +4,23 @@
   fetchFromSourcehut,
   lua,
   luaPackages,
+  pandoc,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fennel-ls";
-  version = "0.1.3";
+  version = "0.2.1";
 
   src = fetchFromSourcehut {
     owner = "~xerool";
     repo = "fennel-ls";
     rev = finalAttrs.version;
-    hash = "sha256-7NifEbOH8TDzon3f6w4I/7uryE1e9M5iYvqEb0hLv5s=";
+    hash = "sha256-6ZbGRTBBRktudGVBZ+UMn8l0+wKa8f5dg7UOwLhOT7E=";
   };
   buildInputs = [
     lua
     luaPackages.fennel
   ];
+  nativeBuildInputs = [ pandoc ];
   makeFlags = [ "PREFIX=$(out)" ];
   installFlags = [ "PREFIX=$(out)" ];
 
