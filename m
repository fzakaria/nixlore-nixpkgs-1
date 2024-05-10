From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python31{1,2}Packages.duckduckgo-search: use `final: old:` instead of rec in overrideAttrs
Date: Fri, 10 May 2024 12:51:33 +0000
Message-ID: <310576.patch.83b2f02de32e@nixpkgs.nixlore.dev>
In-Reply-To: <310576@nixpkgs.nixlore.dev>
References: <310576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310576/commits/83b2f02de32e822853b3e2cc29158ea2a3f0a53b
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 .../python-modules/duckduckgo-search/default.nix   | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
index c201d56c5036..ce5089d82a39 100644
--- a/pkgs/development/python-modules/duckduckgo-search/default.nix
+++ b/pkgs/development/python-modules/duckduckgo-search/default.nix
@@ -10,27 +10,27 @@
   rustPlatform,
 }:
 let
-  curl-cffi_0_7_0 = curl-cffi.overrideAttrs (oldAttrs: rec {
+  curl-cffi_0_7_0 = curl-cffi.overrideAttrs (final: old: {
     version = "0.7.0b4";
     src = fetchFromGitHub {
       owner = "yifeikong";
       repo = "curl_cffi";
-      rev = "v${version}";
+      rev = "v${final.version}";
       hash = "sha256-txrJNUzswAPeH4Iazn0iKJI0Rqk0HHRoDrtTfDHKMoo=";
     };
   });
 
-  orjson_3_10_3 = orjson.overrideAttrs (oldAttrs: rec {
+  orjson_3_10_3 = orjson.overrideAttrs (final: old: {
     version = "3.10.3";
     src = fetchFromGitHub {
       owner = "ijl";
-      repo = "orjson";
-      rev = "refs/tags/${version}";
+      repo = old.pname;
+      rev = "refs/tags/${final.version}";
       hash = "sha256-bK6wA8P/IXEbiuJAx7psd0nUUKjR1jX4scFfJr1MBAk=";
     };
     cargoDeps = rustPlatform.fetchCargoTarball {
-      inherit src;
-      name = "${oldAttrs.pname}-${version}";
+      inherit (final) src;
+      name = "${old.pname}-${final.version}";
       hash = "sha256-ilGq+/gPSuNwURUWy2ZxInzmUv+PxYMxd8esxrMpr2o=";
     };
   });
