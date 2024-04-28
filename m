From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revup: rework
Date: Sun, 28 Apr 2024 12:22:05 +0000
Message-ID: <307451.patch.ad383c8ee548@nixpkgs.nixlore.dev>
In-Reply-To: <307451@nixpkgs.nixlore.dev>
References: <307451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307451/commits/ad383c8ee54888fd760b971f76715686503d48b3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of rec (at all costs!)
- passthru
  - updateScript
  - tests.version
---
 pkgs/by-name/re/revup/package.nix | 125 ++++++++++++++++--------------
 1 file changed, 68 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/re/revup/package.nix b/pkgs/by-name/re/revup/package.nix
index 3046a893b4b9..8b179fb5d0f5 100644
--- a/pkgs/by-name/re/revup/package.nix
+++ b/pkgs/by-name/re/revup/package.nix
@@ -1,67 +1,78 @@
-{ lib
-, stdenv
-, python3
-, fetchPypi
+{
+  lib,
+  fetchPypi,
+  gitUpdater,
+  python3Packages,
+  stdenv,
+  testers,
 }:
 
 let
-  pname = "revup";
-  version = "0.3.0";
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-LrSRcnWc4AvWbpSrOLprs+rVM0sR1joLat3g9og6BwE=";
-  };
-in
-python3.pkgs.buildPythonPackage {
-  inherit pname version src;
+  self = python3Packages.buildPythonApplication {
+    pname = "revup";
+    version = "0.3.0";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit (self) pname version;
+      hash = "sha256-LrSRcnWc4AvWbpSrOLprs+rVM0sR1joLat3g9og6BwE=";
+    };
 
-  nativeBuildInputs = with python3.pkgs; [
-    pip
-    setuptools
-    wheel
-  ];
+    nativeBuildInputs = with python3Packages; [
+      pip
+      setuptools
+      wheel
+    ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    aiohttp
-    aiosignal
-    async-lru
-    async-timeout
-    charset-normalizer
-    multidict
-    requests
-    rich
-    yarl
-  ];
+    propagatedBuildInputs = with python3Packages; [
+      aiohttp
+      aiosignal
+      async-lru
+      async-timeout
+      charset-normalizer
+      multidict
+      requests
+      rich
+      yarl
+    ];
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytest
-  ];
+    nativeCheckInputs = with python3Packages; [
+      pytest
+    ];
 
-  meta = {
-    homepage = "https://github.com/Skydio/revup";
-    changelog = "https://github.com/Skydio/revup/releases/tag/v${version}";
-    description = " Revolutionary github tools";
-    longDescription = ''
-      Revup provides command-line tools that allow developers to iterate faster
-      on parallel changes and reduce the overhead of creating and maintaining
-      code reviews.
+    passthru = {
+      updateScript = gitUpdater { };
+      tests.version = testers.testVersion {
+        package = self;
+      };
+    };
 
-      Features:
+    meta = {
+      homepage = "https://github.com/Skydio/revup";
+      description = "Efficient git workflow and code review toolkit";
+      longDescription = ''
+        Revup provides command-line tools that allow developers to iterate
+        faster on parallel changes and reduce the overhead of creating and
+        maintaining code reviews.
 
-      - Revup creates multiple independent chains of branches for you in the
-        background and without touching your working tree. It then creates and
-        manages github pull requests for all those branches.
-      - Pull requests target the actual base branch and can be merged manually
-        or by continuous integration
-      - Rebase detection saves time and continuous integration cost by not
-        re-pushing if the patch hasn't changed
-      - Adds reviewers, labels, and creates drafts all from the commit text
-      - Adds auto-updating "review graph" and "patchsets" elements to make pull
-        requests easier to navigate revup amend and revup restack save time by
-        replacing slow rebases
-    '';
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    mainProgram = "revup";
+        Features:
+
+        - Revup creates multiple independent chains of branches for you in the
+          background and without touching your working tree. It then creates and
+          manages github pull requests for all those branches.
+        - Pull requests target the actual base branch and can be merged manually
+          or by continuous integration
+        - Rebase detection saves time and continuous integration cost by not
+          re-pushing if the patch hasn't changed
+        - Adds reviewers, labels, and creates drafts all from the commit text
+        - Adds auto-updating "review graph" and "patchsets" elements to make
+          pull requests easier to navigate
+        - revup amend and revup restack save time by replacing slow rebases
+      '';
+      license = lib.licenses.mit;
+      mainProgram = "revup";
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
   };
-}
+in
+self
