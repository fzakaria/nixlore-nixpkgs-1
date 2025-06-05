From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] ortp: 5.2.109 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:10 +0000
Message-ID: <414360.patch.0a5c8a2baa1f@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/0a5c8a2baa1f824522879ae0eb242ba87e0c8e21
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/or/ortp/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/or/ortp/package.nix b/pkgs/by-name/or/ortp/package.nix
index 958453e58784..66bbf72237f6 100644
--- a/pkgs/by-name/or/ortp/package.nix
+++ b/pkgs/by-name/or/ortp/package.nix
@@ -6,17 +6,17 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ortp";
-  version = "5.2.109";
+  version = "5.3.72";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
     repo = "ortp";
-    rev = version;
-    hash = "sha256-EgUPICdKi8c/E6uonZB4DKyOZ3Od4JM5/bR2U6cq9ew=";
+    rev = finalAttrs.version;
+    hash = "sha256-xItIVweRenH9uSCg9E9BRG2uxem9wY8cKoJwBqHcBMo=";
   };
 
   # Do not build static libraries
@@ -35,4 +35,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ jluttine ];
   };
-}
+})
