From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.opensearch-py: patch broken tests from upstream
Date: Fri, 01 Nov 2024 13:26:48 +0000
Message-ID: <352871.patch.3ed3a5101b1d@nixpkgs.nixlore.dev>
In-Reply-To: <352871@nixpkgs.nixlore.dev>
References: <352871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352871/commits/3ed3a5101b1d443f2bd565cdc668dc5b93490f01
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opensearch-py/default.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/opensearch-py/default.nix b/pkgs/development/python-modules/opensearch-py/default.nix
index 0914a8ca6701..34abc901a2f5 100644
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
