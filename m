From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] osquery: restore tests in passthru
Date: Mon, 15 Jul 2024 13:38:59 +0000
Message-ID: <327372.patch.9c2ad8af27b3@nixpkgs.nixlore.dev>
In-Reply-To: <327372@nixpkgs.nixlore.dev>
References: <327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327372/commits/9c2ad8af27b37ce765544428abbcf76107ff4a48
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previous update accidentally removed the tests
---
 pkgs/tools/system/osquery/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
index 1946a6f82005..4c9d5b54cb0f 100644
--- a/pkgs/tools/system/osquery/default.nix
+++ b/pkgs/tools/system/osquery/default.nix
@@ -12,6 +12,7 @@
 , writeShellApplication
 , jq
 , removeReferencesTo
+, nixosTests
 }:
 
 let
@@ -118,6 +119,9 @@ stdenvNoCC.mkDerivation rec {
 
   passthru = {
     inherit extractOpensslInfo opensslSrc toolchain;
+    tests = {
+      inherit (nixosTests) osquery;
+    };
   };
 
   meta = with lib; {
