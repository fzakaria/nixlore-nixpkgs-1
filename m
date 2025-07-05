From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tslib: refactor
Date: Sat, 05 Jul 2025 06:59:02 +0000
Message-ID: <422628.patch.0299c4ffa293@nixpkgs.nixlore.dev>
In-Reply-To: <422628@nixpkgs.nixlore.dev>
References: <422628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422628/commits/0299c4ffa293bd2a2b1540762a4d362f0b0168dd
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tslib/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
index 4ab8ddda9b62..c2ee8aa03dde 100644
--- a/pkgs/by-name/ts/tslib/package.nix
+++ b/pkgs/by-name/ts/tslib/package.nix
@@ -8,13 +8,12 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "tslib";
   version = "1.23";
-  hash = "sha256-2YJDADh/WCksAEIjngAdji98YGmwjpvxSBZkxAwFc7k=";
 
   src = fetchFromGitHub {
     owner = "libts";
     repo = "tslib";
-    rev = finalAttrs.version;
-    sha256 = finalAttrs.hash;
+    tag = finalAttrs.version;
+    hash = "sha256-2YJDADh/WCksAEIjngAdji98YGmwjpvxSBZkxAwFc7k=";
   };
 
   nativeBuildInputs = [ cmake ];
