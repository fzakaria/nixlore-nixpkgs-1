From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.grain: skip failing test
Date: Fri, 11 Dec 2026 12:05:57 +0000
Message-ID: <600757.patch.efb08c1e05ca@nixpkgs.nixlore.dev>
In-Reply-To: <600757@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757/commits/efb08c1e05ca3e33be03be116ac80d12e2ffc664
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grain/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/grain/default.nix b/pkgs/development/python-modules/grain/default.nix
index 391320793967..1e59e4fd5d74 100644
--- a/pkgs/development/python-modules/grain/default.nix
+++ b/pkgs/development/python-modules/grain/default.nix
@@ -98,6 +98,8 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Requires tensorflow
     "${placeholder "out"}/${python.sitePackages}/grain/_src/core/tf_import_smoke_test.py"
+    # fails in pytest according to upstream
+    "${placeholder "out"}/${python.sitePackages}/grain/_src/python/grain_logging_test.py"
   ];
   disabledTests = [
     # AssertionError: no logs of level INFO or higher triggered on root
