From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] check-meta: pretty-print platformConstraints errors
Date: Sun, 13 Oct 2024 11:05:20 +0000
Message-ID: <348238.patch.ead9589aaf67@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238/commits/ead9589aaf67dae2af830a9a7d06e10b44a89de4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index adff97a26914..2384cf0b1df1 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -528,6 +528,7 @@ let
         toPretty' = toPretty {
           allowPrettyValues = true;
           indent = "  ";
+          customPrinters = lib.meta.platform.prettyPrinters;
         };
       in
       {
@@ -536,9 +537,18 @@ let
         errormsg = ''
           is not available on the requested hostPlatform:
             hostPlatform.config = "${hostPlatform.config}"
-            package.meta.platforms = ${toPretty' (attrs.meta.platforms or [ ])}
-            package.meta.badPlatforms = ${toPretty' (attrs.meta.badPlatforms or [ ])}
-        '';
+            ${
+              if attrs.meta ? platformConstraints then
+                ''
+                  package.platformConstraints:
+                    ${toPretty' attrs.meta.platformConstraints}
+                ''
+              else
+                ''
+                  package.meta.platforms = ${toPretty' (attrs.meta.platforms or [ ])}
+                  package.meta.badPlatforms = ${toPretty' (attrs.meta.badPlatforms or [ ])}
+                ''
+            }'';
       }
     else if !(hasAllowedInsecure attrs) then
       {
