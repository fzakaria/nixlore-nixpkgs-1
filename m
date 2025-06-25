From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arcadio@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] star: 2.7.10b -> 2.7.11b
Date: Wed, 25 Jun 2025 15:44:43 +0000
Message-ID: <419937.patch.0b628255ce7d@nixpkgs.nixlore.dev>
In-Reply-To: <419937@nixpkgs.nixlore.dev>
References: <419937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419937/commits/0b628255ce7d3babd3deee4c2ce2b36503507d55
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
index 7b2d3405afd5..43a4989962e2 100644
--- a/pkgs/by-name/st/star/package.nix
+++ b/pkgs/by-name/st/star/package.nix
@@ -2,18 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  xxd,
   zlib,
 }:
 
 stdenv.mkDerivation rec {
   pname = "star";
-  version = "2.7.10b";
+  version = "2.7.11b";
 
   src = fetchFromGitHub {
     repo = "STAR";
     owner = "alexdobin";
     rev = version;
-    sha256 = "sha256-58Y4lzqXwBhRlXcionUg2IhAg5znNUuyr/FsuNZd+5Q=";
+    sha256 = "sha256-4EoS9NOKUwfr6TDdjAqr4wGS9cqVX5GYptiOCQpmg9c=";
   };
 
   sourceRoot = "${src.name}/source";
@@ -22,6 +23,8 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace "/bin/rm" "rm"
   '';
 
+  nativeBuildInputs = [ xxd ];
+
   buildInputs = [ zlib ];
 
   buildFlags = [
