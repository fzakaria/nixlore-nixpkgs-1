From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] openjfx17: 17.0.11-ga -> 17.0.11+3
Date: Thu, 24 Oct 2024 21:06:23 +0000
Message-ID: <351025.patch.09adc5dc965b@nixpkgs.nixlore.dev>
In-Reply-To: <351025@nixpkgs.nixlore.dev>
References: <351025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351025/commits/09adc5dc965bb9edfb69b258876727b06f018553
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is fun: the hash here is actually the hash we had previously
for 17.0.6+3. 614dc610feb174b3a220d7cda36e7fbf565fc172 bumped to
this version, with the correct hash, but then the conversion to use
the Gradle setup hook in e6f8a3babaadc3e1560e5143610cf1098fee4a77
regressed it back, presumably due to a merge issue, and of course
nobody noticed until now.

Drop an upstreamed WebKit Ruby compatibility fix that should never have
been needed for the version we advertised this as being at the time.

Fixes: e6f8a3babaadc3e1560e5143610cf1098fee4a77
---
 pkgs/by-name/op/openjfx/17/deps.json   | 4 ++--
 pkgs/by-name/op/openjfx/17/source.json | 4 ++--
 pkgs/by-name/op/openjfx/package.nix    | 5 -----
 3 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/openjfx/17/deps.json b/pkgs/by-name/op/openjfx/17/deps.json
index a9fa40a91be1..ec1816339f40 100644
--- a/pkgs/by-name/op/openjfx/17/deps.json
+++ b/pkgs/by-name/op/openjfx/17/deps.json
@@ -7,8 +7,8 @@
   }
  },
  "https://github.com": {
-  "unicode-org/icu/releases/download/release-71-1/icu4c-71_1-data-bin-l": {
-   "zip": "sha256-pVWIy0BkICsthA5mxhR9SJQHleMNnaEcGl/AaLi5qZM="
+  "unicode-org/icu/releases/download/release-73-1/icu4c-73_1-data-bin-l": {
+   "zip": "sha256-QDgpjuAqDDiRcYXvj/Tr3pyLVSx3f9A+TfbGtLGCXiA="
   }
  },
  "https://repo.maven.apache.org/maven2": {
diff --git a/pkgs/by-name/op/openjfx/17/source.json b/pkgs/by-name/op/openjfx/17/source.json
index 932875548f4b..df4010708c42 100644
--- a/pkgs/by-name/op/openjfx/17/source.json
+++ b/pkgs/by-name/op/openjfx/17/source.json
@@ -1,6 +1,6 @@
 {
+  "hash": "sha256-WV8NHlYlt7buGbirLSorLnS2TnyBD17zUquFfwSL3xE=",
   "owner": "openjdk",
   "repo": "jfx17u",
-  "rev": "17.0.11-ga",
-  "sha256": "sha256-9VfXk2EfMebMyVKPohPRP2QXRFf8XemUtfY0JtBCHyw="
+  "rev": "refs/tags/17.0.11+3"
 }
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 96269280f7b6..aaac6be0c9cd 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -139,11 +139,6 @@ stdenv.mkDerivation {
         -i modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/Heap.cpp \
            modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/IsoSharedPageInlines.h
 
-    ''
-    + lib.optionalString (!atLeast21) ''
-      substituteInPlace modules/javafx.web/src/main/native/Source/JavaScriptCore/offlineasm/parser.rb \
-        --replace-fail "File.exists?" "File.exist?"
-
     ''
     + ''
       ln -s $config gradle.properties
