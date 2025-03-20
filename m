From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lief: modernize
Date: Thu, 20 Mar 2025 05:34:20 +0000
Message-ID: <391478.patch.cee41d8cc864@nixpkgs.nixlore.dev>
In-Reply-To: <391478@nixpkgs.nixlore.dev>
References: <391478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391478/commits/cee41d8cc8641ddfc412001f828b542daf9b0aca
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use stdenv finalAttrs pattern and newer fetchFromGitHub arguments.
---
 pkgs/development/libraries/lief/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
index ab1786cef936..edfab6d8d132 100644
--- a/pkgs/development/libraries/lief/default.nix
+++ b/pkgs/development/libraries/lief/default.nix
@@ -15,15 +15,15 @@ let
     ps.setuptools
   ]);
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lief";
   version = "0.16.4";
 
   src = fetchFromGitHub {
     owner = "lief-project";
     repo = "LIEF";
-    rev = version;
-    sha256 = "sha256-3rLnT/zs7YrAYNc8I2EJevl98LHGcXFf7bVlJJfxqRc=";
+    tag = finalAttrs.version;
+    hash = "sha256-3rLnT/zs7YrAYNc8I2EJevl98LHGcXFf7bVlJJfxqRc=";
   };
 
   outputs = [
@@ -69,4 +69,4 @@ stdenv.mkDerivation rec {
       genericnerdyusername
     ];
   };
-}
+})
