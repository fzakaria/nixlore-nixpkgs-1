From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] belle-sip: 5.2.98 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:08 +0000
Message-ID: <414360.patch.1f9228fc140d@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/1f9228fc140d4ffb3551331cef9f22979c005978
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/be/belle-sip/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/belle-sip/package.nix b/pkgs/by-name/be/belle-sip/package.nix
index 8d98b8168198..9de86555df61 100644
--- a/pkgs/by-name/be/belle-sip/package.nix
+++ b/pkgs/by-name/be/belle-sip/package.nix
@@ -10,17 +10,17 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "belle-sip";
-  version = "5.2.98";
+  version = "5.3.72";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
     repo = "belle-sip";
-    rev = version;
-    hash = "sha256-PZnAB+LOlwkiJO0ICqYqn0TgqQY2KdUbgGJRFSzGxdE=";
+    rev = finalAttrs.version;
+    hash = "sha256-OaPNDk3NewGXlwcoKZcCjZRzquvAxn/mwQz57YWwyHE=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -58,4 +58,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ jluttine ];
   };
-}
+})
