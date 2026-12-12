From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.httpx-curl-cffi: 0.1.5 -> 0.1.7
Date: Sat, 12 Dec 2026 17:18:12 +0000
Message-ID: <601429.patch.e2dcdfd88dc2@nixpkgs.nixlore.dev>
In-Reply-To: <601429@nixpkgs.nixlore.dev>
References: <601429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601429/commits/e2dcdfd88dc23c395be269cbd39e92ee88db30a1
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx-curl-cffi/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-curl-cffi/default.nix b/pkgs/development/python-modules/httpx-curl-cffi/default.nix
index 8420f97e8c99..9be3a926f247 100644
--- a/pkgs/development/python-modules/httpx-curl-cffi/default.nix
+++ b/pkgs/development/python-modules/httpx-curl-cffi/default.nix
@@ -2,25 +2,27 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pdm-backend,
+  hatchling,
   curl-cffi,
   httpx,
   typing-extensions,
+  uv-dynamic-versioning,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "httpx-curl-cffi";
-  version = "0.1.5";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "httpx_curl_cffi";
     inherit (finalAttrs) version;
-    hash = "sha256-F37plo6doUJAcBeBbMP7CKsoGxNPdzqTWbakZQpsgfM=";
+    hash = "sha256-h+nnMT7qobfRfRBNkpL5WtF95zFmqbZKUjzs5qdYPA4=";
   };
 
   build-system = [
-    pdm-backend
+    hatchling
+    uv-dynamic-versioning
   ];
 
   dependencies = [
