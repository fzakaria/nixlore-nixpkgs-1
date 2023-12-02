From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nbd: add missing libnl dependency
Date: Sat, 02 Dec 2023 17:23:51 +0000
Message-ID: <271718.patch.8c124f6e1e9b@nixpkgs.nixlore.dev>
In-Reply-To: <271718@nixpkgs.nixlore.dev>
References: <271718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271718/commits/8c124f6e1e9b0ef4ccec68e371a84b537984d1bd
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nbd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/nbd/default.nix b/pkgs/tools/networking/nbd/default.nix
index cf9da8bbac33..c3e714bde84c 100644
--- a/pkgs/tools/networking/nbd/default.nix
+++ b/pkgs/tools/networking/nbd/default.nix
@@ -6,6 +6,7 @@
 , which
 , bison
 , nixosTests
+, libnl
 , linuxHeaders
 , gnutls
 }:
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
     glib
     gnutls
   ] ++ lib.optionals stdenv.isLinux [
+    libnl
     linuxHeaders
   ];
 
