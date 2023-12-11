From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcfflasher: 4.0.3-beta -> 4.3.0-beta
Date: Mon, 11 Dec 2023 11:03:47 +0000
Message-ID: <273519.patch.0ea45cd17b94@nixpkgs.nixlore.dev>
In-Reply-To: <273519@nixpkgs.nixlore.dev>
References: <273519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273519/commits/0ea45cd17b9454344e86473a1743d1239360d628
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dresden-elektronik/gcfflasher/compare/v4.0.3-beta...v4.3.0-beta
---
 pkgs/applications/misc/gcfflasher/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/gcfflasher/default.nix b/pkgs/applications/misc/gcfflasher/default.nix
index 14bc6ad012e0..58c1beb78914 100644
--- a/pkgs/applications/misc/gcfflasher/default.nix
+++ b/pkgs/applications/misc/gcfflasher/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gcfflasher";
-  version = "4.0.3-beta";
+  version = "4.3.0-beta";
 
   src = fetchFromGitHub {
     owner = "dresden-elektronik";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-m+iDBfsHo+PLYd3K8JaKwhIXcnj+Q8w7gIgmHp+0plk=";
+    hash = "sha256-H1CZ7rAM1QpdmSnUpvg6ytln/0MQKju/C4aIk3xl0PA=";
   };
 
   nativeBuildInputs = [
@@ -22,11 +22,6 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace 'main_windows.c' 'main_posix.c'
-    '';
-
   buildInputs = lib.optionals stdenv.isLinux [
     libgpiod
   ];
