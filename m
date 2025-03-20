From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohttp-swagger: fix tests
Date: Thu, 20 Mar 2025 12:01:58 +0000
Message-ID: <391551.patch.94775f8a0024@nixpkgs.nixlore.dev>
In-Reply-To: <391551@nixpkgs.nixlore.dev>
References: <391551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391551/commits/94775f8a0024b28d2357c4d113b5b8b82f7fa223
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-swagger/default.nix       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
index 7fd13e12ebbe..c11d68f9f25e 100644
--- a/pkgs/development/python-modules/aiohttp-swagger/default.nix
+++ b/pkgs/development/python-modules/aiohttp-swagger/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   aiohttp,
   jinja2,
@@ -24,6 +25,17 @@ buildPythonPackage rec {
     hash = "sha256-M43sNpbXWXFRTd549cZhvhO35nBB6OH+ki36BzSk87Q=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/cr0hn/aiohttp-swagger/pull/108/commits/a4be5331c8a50d46ea64c4c69e00292300245f3b.patch";
+      hash = "sha256-lPrXzctXl6aNr+SIUpqAFhq49hMeoqTFfckvh5awgPQ=";
+    })
+    (fetchpatch {
+      url = "https://github.com/cr0hn/aiohttp-swagger/pull/108/commits/968f40b23e5bf5cc3e19053c764806574026d3e7.patch";
+      hash = "sha256-tkZ2PbRuciFzV6bx/1HYn9ZWbP/4bEmBHL0ObPz4fMQ=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
