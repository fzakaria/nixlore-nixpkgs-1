From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.opensearch-py: disable broken tests
Date: Sat, 02 Nov 2024 12:19:17 +0000
Message-ID: <352871.c2452973075@nixpkgs.nixlore.dev>
In-Reply-To: <352871@nixpkgs.nixlore.dev>
References: <352871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352871#issuecomment-2452973075
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe these tests can likely also be fixed by applying [opensearch-project/opensearch-py@0ccd417](https://github.com/opensearch-project/opensearch-py/commit/0ccd4173cc49b8e15d2c2f1a5fa7459f6e390a86) from upstream.

Indeed that works. The patch doesn't cleanly apply, so I'll drop this here so you won't have to repeat my work:
```diff
--- a/pkgs/development/python-modules/opensearch-py/default.nix
+++ b/pkgs/development/python-modules/opensearch-py/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   setuptools,
@@ -39,6 +40,17 @@ buildPythonPackage rec {
     hash = "sha256-GC0waXxHRiXVXjhTGbet3HvDKmUBKzoufu/J4fmrM+k=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "opensearch-py-aiohttp-3.10.6-compat.patch";
+      url = "https://github.com/opensearch-project/opensearch-py/commit/0ccd4173cc49b8e15d2c2f1a5fa7459f6e390a86.patch";
+      excludes = [
+        "dev-requirements.txt"
+      ];
+      hash = "sha256-qqS3Nw03q6U3UW1sgQZV3l9SB/Y6Q/RllarTAANgj2A=";
+    })
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
```
