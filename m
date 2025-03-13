From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python313Packages.google-resumable-media: provide brotli for tests
Date: Thu, 13 Mar 2025 18:13:07 +0000
Message-ID: <389579.patch.97adbc53141e@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/97adbc53141e5e578786db52783f8ef64369911b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-resumable-media/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-resumable-media/default.nix b/pkgs/development/python-modules/google-resumable-media/default.nix
index d8ea529bb1d8..7323ae9bc69d 100644
--- a/pkgs/development/python-modules/google-resumable-media/default.nix
+++ b/pkgs/development/python-modules/google-resumable-media/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiohttp,
+  brotli,
   buildPythonPackage,
   fetchPypi,
   google-auth,
@@ -40,6 +41,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    brotli
     google-cloud-testutils
     mock
     pytest-asyncio
