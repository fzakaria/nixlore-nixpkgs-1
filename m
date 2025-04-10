From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-pam: remove BerkeleyDB dependency
Date: Thu, 10 Apr 2025 14:31:32 +0000
Message-ID: <397693.patch.e57de9e331d3@nixpkgs.nixlore.dev>
In-Reply-To: <397693@nixpkgs.nixlore.dev>
References: <397693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397693/commits/e57de9e331d397b6d15495f2e7b99d46f32c5a47
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index 03bbf3299520..36b4f06e2394 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -4,7 +4,7 @@
   buildPackages,
   fetchurl,
   flex,
-  db4,
+  gdbm,
   gettext,
   audit,
   libxcrypt,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional stdenv.buildPlatform.isDarwin gettext;
 
   buildInputs = [
-    db4
+    gdbm
     libxcrypt
   ] ++ lib.optional stdenv.buildPlatform.isLinux audit;
 
