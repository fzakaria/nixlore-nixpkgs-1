From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] lime: 5.2.98 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:12 +0000
Message-ID: <414360.patch.872bf5a5eb70@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/872bf5a5eb7005543d0d7935f990376290290573
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/lime/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/lime/package.nix b/pkgs/by-name/li/lime/package.nix
index 8545552f2c4a..630c192005f0 100644
--- a/pkgs/by-name/li/lime/package.nix
+++ b/pkgs/by-name/li/lime/package.nix
@@ -9,17 +9,17 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lime";
-  version = "5.2.98";
+  version = "5.3.72";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
     repo = "lime";
-    rev = version;
-    hash = "sha256-LdwXBJpwSA/PoCXL+c1pcX1V2Fq/eR6nNmwBKDM1Vr8=";
+    rev = finalAttrs.version;
+    hash = "sha256-iKp0q+nYrqrd5JUuQdE0u+WCNs7JmC7GGUd8TzP9Qs4=";
   };
 
   buildInputs = [
@@ -46,4 +46,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ jluttine ];
   };
-}
+})
