From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] activemq: 6.1.2 -> 6.1.3
Date: Sun, 22 Sep 2024 20:11:11 +0000
Message-ID: <343794.patch.d6f05e3a8467@nixpkgs.nixlore.dev>
In-Reply-To: <343794@nixpkgs.nixlore.dev>
References: <343794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343794/commits/d6f05e3a846768ecf9cafc2f69a68f5313cfbcd1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://activemq.apache.org/components/classic/download/classic-06-01-03
---
 pkgs/by-name/ac/activemq/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/activemq/package.nix b/pkgs/by-name/ac/activemq/package.nix
index 6788978e8d42..3cbb03d6b25e 100644
--- a/pkgs/by-name/ac/activemq/package.nix
+++ b/pkgs/by-name/ac/activemq/package.nix
@@ -4,13 +4,16 @@
   fetchurl,
 }:
 
-stdenvNoCC.mkDerivation rec {
+let
+  version = "6.1.3";
+in
+stdenvNoCC.mkDerivation {
   pname = "activemq";
-  version = "6.1.2";
+  inherit version;
 
   src = fetchurl {
     url = "https://archive.apache.org/dist/activemq/${version}/apache-activemq-${version}-bin.tar.gz";
-    hash = "sha256-EJZWrGvXICxp+eDzrX5BPnl/ZuUMO7utKgaS2c4IBQ0=";
+    hash = "sha256-ytFOgW6ZDxMScJ6/wij0KJXYxUxlLTzVbwtRRWNdx5Q=";
   };
 
   installPhase = ''
