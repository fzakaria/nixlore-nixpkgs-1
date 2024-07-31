From: "wr7" <d-wr7@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glsl_analyzer: 1.4.5 -> 1.5.1
Date: Wed, 31 Jul 2024 20:19:46 +0000
Message-ID: <331369.patch.8fb6d3d92d30@nixpkgs.nixlore.dev>
In-Reply-To: <331369@nixpkgs.nixlore.dev>
References: <331369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331369/commits/8fb6d3d92d30dbb7c5ebddf03bfac66ecc24b4d8
X-GitHub-Login: wr7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glsl_analyzer/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gl/glsl_analyzer/package.nix b/pkgs/by-name/gl/glsl_analyzer/package.nix
index ed57790a27d6..03f0cadd3bd5 100644
--- a/pkgs/by-name/gl/glsl_analyzer/package.nix
+++ b/pkgs/by-name/gl/glsl_analyzer/package.nix
@@ -1,25 +1,22 @@
 { lib
-, pkgs
+, stdenv
 , fetchFromGitHub
-, zig_0_12
-, darwin
+, zig_0_13
 }:
 
-let stdenv = if pkgs.stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else pkgs.stdenv; in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "glsl_analyzer";
-  version = "1.4.5";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "nolanderc";
     repo = "glsl_analyzer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+eYBw/F1RzI5waAkLgbV0J/Td91hbNcAtHcisQaL82k=";
+    hash = "sha256-AIzk05T8JZn8HWSI6JDFUIYl4sutd3HR3Zb+xmJll0g=";
   };
 
   nativeBuildInputs = [
-    zig_0_12.hook
+    zig_0_13.hook
   ];
 
   postPatch = ''
