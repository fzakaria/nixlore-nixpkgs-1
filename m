From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-modules/gem-config: patch pg_query to fix glibc 2.38 compatibility
Date: Tue, 05 Dec 2023 08:58:22 +0000
Message-ID: <272220.patch.7ee5ef8747d3@nixpkgs.nixlore.dev>
In-Reply-To: <272220@nixpkgs.nixlore.dev>
References: <272220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272220/commits/7ee5ef8747d3fa7fc1579b06f55e04bb78eb1679
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ruby-modules/gem-config/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 97715659be0d..a52c39607c05 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -267,7 +267,18 @@ in
     meta.mainProgram = "ruby-parse";
   };
 
-  pg_query = attrs: lib.optionalAttrs (attrs.version == "2.0.2") {
+  pg_query = attrs: lib.optionalAttrs (attrs.version == "2.2.1") {
+    dontBuild = false;
+    patches = [
+      # Fix builds when compiling with glibc >= 2.38.
+      # See https://github.com/pganalyze/pg_query/issues/298
+      (fetchpatch {
+        name = "pg_query_2_2_1_glibc_2_38.patch";
+        url = "https://github.com/octobus-net/ruby-pg_query/commit/200f2aa5d41338ace031a50b29e09bb562e8b220.patch";
+        hash = "sha256-45rgA2VSTuFD2buGya9G7DPovWT0wYiWeFZFxgMigbs=";
+      })
+    ];
+  } // lib.optionalAttrs (attrs.version == "2.0.2") {
     dontBuild = false;
     postPatch = ''
       sed -i "s;'https://codeload.github.com.*';'${fetchurl {
