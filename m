From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: 2.9.7 -> 2.9.10
Date: Thu, 05 Sep 2024 16:25:14 +0000
Message-ID: <339840.patch.8275caf0b488@nixpkgs.nixlore.dev>
In-Reply-To: <339840@nixpkgs.nixlore.dev>
References: <339840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339840/commits/8275caf0b488e8bdfae595124e428ee9404f3b88
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.haproxy.org/download/2.9/src/CHANGELOG

Fixes: CVE-2024-45506
---
 pkgs/tools/networking/haproxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
index 225c4b1c8cd9..118f9631fa67 100644
--- a/pkgs/tools/networking/haproxy/default.nix
+++ b/pkgs/tools/networking/haproxy/default.nix
@@ -29,11 +29,11 @@ let
   sslPkg = sslPkgs.${sslLibrary};
 in stdenv.mkDerivation (finalAttrs: {
   pname = "haproxy";
-  version = "2.9.7";
+  version = "2.9.10";
 
   src = fetchurl {
     url = "https://www.haproxy.org/download/${lib.versions.majorMinor finalAttrs.version}/src/haproxy-${finalAttrs.version}.tar.gz";
-    hash = "sha256-0aClbwCKjS8Ae8DDffaylSUg0fTd4zuNOAJxDlFYwTE=";
+    hash = "sha256-xWG3XhAxE13Hc8e7ru725T0koqzNJ6DrzliDzbEmQMA=";
   };
 
   buildInputs = [ sslPkg zlib libxcrypt ]
