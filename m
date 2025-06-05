From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] bzrtp: 5.2.111 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:09 +0000
Message-ID: <414360.patch.e95d9707af6f@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/e95d9707af6f54f29d8f5f9c590ed209009e5a50
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/bz/bzrtp/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bz/bzrtp/package.nix b/pkgs/by-name/bz/bzrtp/package.nix
index 891e168b0d2a..e6ac9299ad0d 100644
--- a/pkgs/by-name/bz/bzrtp/package.nix
+++ b/pkgs/by-name/bz/bzrtp/package.nix
@@ -7,17 +7,17 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bzrtp";
-  version = "5.2.111";
+  version = "5.3.72";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
     repo = "bzrtp";
-    rev = version;
-    hash = "sha256-sLvvQhJ9uVt/dx57xs9ftY/ETi46xmyGDH8372zpqj8=";
+    rev = finalAttrs.version;
+    hash = "sha256-yPwM8W4mc+zLudAS6mQM/buWEGjdYR75NXBkxHQUKK4=";
   };
 
   buildInputs = [
@@ -42,4 +42,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ jluttine ];
   };
-}
+})
