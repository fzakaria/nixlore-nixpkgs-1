From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] seafile-shared: 9.0.8 -> 9.0.13
Date: Tue, 31 Dec 2024 01:55:28 +0000
Message-ID: <369550.patch.706c8fb6e886@nixpkgs.nixlore.dev>
In-Reply-To: <369550@nixpkgs.nixlore.dev>
References: <369550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369550/commits/706c8fb6e886753151b249495826a287610d6027
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seafile-shared/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/se/seafile-shared/package.nix b/pkgs/by-name/se/seafile-shared/package.nix
index 4e9f5c40d3f3..f3746c208b16 100644
--- a/pkgs/by-name/se/seafile-shared/package.nix
+++ b/pkgs/by-name/se/seafile-shared/package.nix
@@ -1,32 +1,32 @@
 {
-  lib,
   stdenv,
+  lib,
   fetchFromGitHub,
   autoreconfHook,
+  pkg-config,
   curl,
+  libargon2,
   libevent,
   libsearpc,
   libuuid,
-  pkg-config,
+  libwebsockets,
   python3,
   sqlite,
   vala,
-  libwebsockets,
 }:
 
 stdenv.mkDerivation rec {
   pname = "seafile-shared";
-  version = "9.0.8";
+  version = "9.0.13";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seafile";
-    rev = "v${version}";
-    sha256 = "sha256-IpRCgPxYy1El4EEvVEfzAlbxP/osQUb7pCP3/BhkecU=";
+    tag = "v${version}";
+    sha256 = "sha256-QRmm9HqmW9ERoxnuw089yAVp4JMUTGTcl7Dq3yz7YFQ=";
   };
 
   nativeBuildInputs = [
-    libwebsockets
     autoreconfHook
     vala
     pkg-config
@@ -35,11 +35,13 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    curl
+    libargon2
+    libevent
+    libsearpc
     libuuid
+    libwebsockets
     sqlite
-    libsearpc
-    libevent
-    curl
   ];
 
   configureFlags = [
