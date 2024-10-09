From: "dflores1" <david.flores@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bustools: correction on testVersion
Date: Wed, 09 Oct 2024 19:39:16 +0000
Message-ID: <347583.patch.dbd483860c41@nixpkgs.nixlore.dev>
In-Reply-To: <347583@nixpkgs.nixlore.dev>
References: <347583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347583/commits/dbd483860c41f8a76f6e8543016979773cf49b1f
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bustools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bu/bustools/package.nix b/pkgs/by-name/bu/bustools/package.nix
index 08428e56350c..5f7156bbc11c 100644
--- a/pkgs/by-name/bu/bustools/package.nix
+++ b/pkgs/by-name/bu/bustools/package.nix
@@ -5,6 +5,7 @@
   cmake,
   zlib,
   testers,
+  bustools
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ zlib ];
 
   passthru.tests.version = testers.testVersion {
+    package = bustools;
     command = "bustools version";
   };
 
