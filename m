From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] belr: 5.2.98 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:06 +0000
Message-ID: <414360.patch.5950e13888f2@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/5950e13888f2f7d8e61d24a30e4d708fc8e25d38
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/be/belr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/belr/package.nix b/pkgs/by-name/be/belr/package.nix
index 45b9adf08ac0..ac511ee968d2 100644
--- a/pkgs/by-name/be/belr/package.nix
+++ b/pkgs/by-name/be/belr/package.nix
@@ -6,17 +6,17 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "belr";
-  version = "5.2.98";
+  version = "5.3.72";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
     repo = "belr";
-    rev = version;
-    hash = "sha256-4keVUAsTs1DAhOfV71VD28I0PEHnyvW95blplY690LY=";
+    rev = finalAttrs.version;
+    hash = "sha256-c8MYfMNRUSRvzZ+FtpKlP15MNeLCRPp7dsRCZhFs9QE=";
   };
 
   buildInputs = [ bctoolbox ];
@@ -32,4 +32,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ jluttine ];
   };
-}
+})
