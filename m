From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixpkgs-manual.{lib-docs,tests}: Fix cross build
Date: Fri, 06 Dec 2024 19:51:31 +0000
Message-ID: <362546.patch.8a6ca8f17ca8@nixpkgs.nixlore.dev>
In-Reply-To: <362546@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546/commits/8a6ca8f17ca8b5123f81beab5fc648949e9ca473
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/lib-function-docs.nix | 2 +-
 doc/tests/manpage-urls.nix            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index 61671bd39059..51b4601975c3 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -95,7 +95,7 @@ stdenvNoCC.mkDerivation {
     fileset = ../../lib;
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     nixdoc
     nix
   ];
diff --git a/doc/tests/manpage-urls.nix b/doc/tests/manpage-urls.nix
index 214c23616009..913aebe4ebe8 100644
--- a/doc/tests/manpage-urls.nix
+++ b/doc/tests/manpage-urls.nix
@@ -17,7 +17,7 @@ invalidateFetcherByDrvHash (
     {
       nativeBuildInputs = [
         cacert
-        (python3.withPackages (p: [
+        (python3.pythonOnBuildForHost.withPackages (p: [
           p.aiohttp
           p.rich
           p.structlog
