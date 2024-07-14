From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osquery: restore tests in passthru
Date: Sun, 14 Jul 2024 18:38:03 +0000
Message-ID: <327174.patch.9ca507365baf@nixpkgs.nixlore.dev>
In-Reply-To: <327174@nixpkgs.nixlore.dev>
References: <327174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327174/commits/9ca507365baf1d6fd0012fb688b249e41ddaef6d
X-GitHub-Login: squalus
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
