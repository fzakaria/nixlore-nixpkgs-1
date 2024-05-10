From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python31{1,2}Packages.duckduckgo-search: format with nixfmt-rfc-style
Date: Fri, 10 May 2024 12:51:34 +0000
Message-ID: <310576.patch.4157ec3ea604@nixpkgs.nixlore.dev>
In-Reply-To: <310576@nixpkgs.nixlore.dev>
References: <310576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310576/commits/4157ec3ea60494401d84566f3c50975115d28752
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../duckduckgo-search/default.nix             | 50 ++++++++++---------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
index ce5089d82a39..cb09514920f6 100644
--- a/pkgs/development/python-modules/duckduckgo-search/default.nix
+++ b/pkgs/development/python-modules/duckduckgo-search/default.nix
@@ -10,30 +10,34 @@
   rustPlatform,
 }:
 let
-  curl-cffi_0_7_0 = curl-cffi.overrideAttrs (final: old: {
-    version = "0.7.0b4";
-    src = fetchFromGitHub {
-      owner = "yifeikong";
-      repo = "curl_cffi";
-      rev = "v${final.version}";
-      hash = "sha256-txrJNUzswAPeH4Iazn0iKJI0Rqk0HHRoDrtTfDHKMoo=";
-    };
-  });
+  curl-cffi_0_7_0 = curl-cffi.overrideAttrs (
+    final: old: {
+      version = "0.7.0b4";
+      src = fetchFromGitHub {
+        owner = "yifeikong";
+        repo = "curl_cffi";
+        rev = "v${final.version}";
+        hash = "sha256-txrJNUzswAPeH4Iazn0iKJI0Rqk0HHRoDrtTfDHKMoo=";
+      };
+    }
+  );
 
-  orjson_3_10_3 = orjson.overrideAttrs (final: old: {
-    version = "3.10.3";
-    src = fetchFromGitHub {
-      owner = "ijl";
-      repo = old.pname;
-      rev = "refs/tags/${final.version}";
-      hash = "sha256-bK6wA8P/IXEbiuJAx7psd0nUUKjR1jX4scFfJr1MBAk=";
-    };
-    cargoDeps = rustPlatform.fetchCargoTarball {
-      inherit (final) src;
-      name = "${old.pname}-${final.version}";
-      hash = "sha256-ilGq+/gPSuNwURUWy2ZxInzmUv+PxYMxd8esxrMpr2o=";
-    };
-  });
+  orjson_3_10_3 = orjson.overrideAttrs (
+    final: old: {
+      version = "3.10.3";
+      src = fetchFromGitHub {
+        owner = "ijl";
+        repo = "orjson";
+        rev = "refs/tags/${final.version}";
+        hash = "sha256-bK6wA8P/IXEbiuJAx7psd0nUUKjR1jX4scFfJr1MBAk=";
+      };
+      cargoDeps = rustPlatform.fetchCargoTarball {
+        inherit (final) src;
+        name = "${old.pname}-${final.version}";
+        hash = "sha256-ilGq+/gPSuNwURUWy2ZxInzmUv+PxYMxd8esxrMpr2o=";
+      };
+    }
+  );
 in
 buildPythonPackage rec {
   pname = "duckduckgo-search";
