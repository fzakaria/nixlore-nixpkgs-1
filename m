From: "exit-b" <exitb@textmode.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sacc: fix Darwin build
Date: Fri, 22 Nov 2024 08:54:47 +0000
Message-ID: <358095.patch.fbf13b57e0e2@nixpkgs.nixlore.dev>
In-Reply-To: <358095@nixpkgs.nixlore.dev>
References: <358095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358095/commits/fbf13b57e0e29bd2d879cbce7e33a0beb80e719e
X-GitHub-Login: exit-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CFLAGS is ignored in this case leading to failed build on Darwin. The change uses OSCFLAGS which is specifically used to pass OS-specific CFLAGS is this project, without overwriting the general CFLAGS specified in config.mk.
---
 pkgs/by-name/sa/sacc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sacc/package.nix b/pkgs/by-name/sa/sacc/package.nix
index 92907d8a110d..50599651c985 100644
--- a/pkgs/by-name/sa/sacc/package.nix
+++ b/pkgs/by-name/sa/sacc/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses libressl ];
 
-  CFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-D_DARWIN_C_SOURCE"
+  makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "OSCFLAGS=-D_DARWIN_C_SOURCE"
   ];
 
   postPatch = ''
