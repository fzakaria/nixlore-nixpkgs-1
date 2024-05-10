From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python31{1,2}Packages.duckduckgo-search: add passthru optinal dependency lxml
Date: Fri, 10 May 2024 12:51:35 +0000
Message-ID: <310576.patch.28440a293f47@nixpkgs.nixlore.dev>
In-Reply-To: <310576@nixpkgs.nixlore.dev>
References: <310576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310576/commits/28440a293f47d0e160b069aaeaa56ef55ae2caec
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/duckduckgo-search/default.nix         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
index cb09514920f6..a06c16586b0a 100644
--- a/pkgs/development/python-modules/duckduckgo-search/default.nix
+++ b/pkgs/development/python-modules/duckduckgo-search/default.nix
@@ -7,7 +7,12 @@
   setuptools,
   orjson,
   curl-cffi,
+
+  # To build orjson
   rustPlatform,
+
+  # Optional dependencies
+  lxml,
 }:
 let
   curl-cffi_0_7_0 = curl-cffi.overrideAttrs (
@@ -61,6 +66,10 @@ buildPythonPackage rec {
     curl-cffi_0_7_0
   ];
 
+  passthru.optional-dependencies = {
+    lxml = [ lxml ];
+  };
+
   doCheck = false; # tests require network access
 
   pythonImportsCheck = [ "duckduckgo_search" ];
