From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] belcard: 5.2.98 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:07 +0000
Message-ID: <414360.patch.8bf161769aa6@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/8bf161769aa62ca80fefb38466ca05e7b98488a8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/be/belcard/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/belcard/package.nix b/pkgs/by-name/be/belcard/package.nix
index 2dd3884d079a..b0df66c3060c 100644
--- a/pkgs/by-name/be/belcard/package.nix
+++ b/pkgs/by-name/be/belcard/package.nix
@@ -7,17 +7,17 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "belcard";
-  version = "5.2.98";
+  version = "5.3.72";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
     repo = "belcard";
-    rev = version;
-    sha256 = "sha256-pRNJ1bDS2v0Cn+6cxMeFa0JQ27UZR6kCI9P6gQ5W2GA=";
+    rev = finalAttrs.version;
+    sha256 = "sha256-bRJNlTPB3h4YRs3N2CyrjLCkuGKPDN4PQhU24Y4LFKQ=";
   };
 
   buildInputs = [
@@ -38,4 +38,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ jluttine ];
   };
-}
+})
