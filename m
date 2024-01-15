From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] live555: 2023.05.10 -> 2023.06.20
Date: Mon, 15 Jan 2024 23:55:22 +0000
Message-ID: <281240.patch.4c3bb87d8cc4@nixpkgs.nixlore.dev>
In-Reply-To: <281240@nixpkgs.nixlore.dev>
References: <281240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281240/commits/4c3bb87d8cc4dbd526aca6ff66cd9eaa0d44861d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addresses CVE-2023-37117
---
 pkgs/development/libraries/live555/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/live555/default.nix b/pkgs/development/libraries/live555/default.nix
index 369e9ff825f7..831a44b21f62 100644
--- a/pkgs/development/libraries/live555/default.nix
+++ b/pkgs/development/libraries/live555/default.nix
@@ -10,17 +10,20 @@
 
 stdenv.mkDerivation rec {
   pname = "live555";
-  version = "2023.05.10";
+  version = "2023.06.20";
 
   src = fetchurl {
     urls = [
       "http://www.live555.com/liveMedia/public/live.${version}.tar.gz"
+      "https://src.rrz.uni-hamburg.de/files/src/live555/live.${version}.tar.gz"
       "https://download.videolan.org/contrib/live555/live.${version}.tar.gz"
       "mirror://sourceforge/slackbuildsdirectlinks/live.${version}.tar.gz"
     ];
-    sha256 = "sha256-6ph9x4UYELkkJVIE9r25ycc5NOYbPcgAy9LRZebvGFY=";
+    sha256 = "sha256-TXl+al+M/VcFHNWAcrm8n2ZX3qPxzibpAe+4dNM5G7o=";
   };
 
+  env.CXXFLAGS = toString [ "-std=c++20" ];
+
   nativeBuildInputs = lib.optional stdenv.isDarwin darwin.cctools;
 
   buildInputs = [ openssl ];
