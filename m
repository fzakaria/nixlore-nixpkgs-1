From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.flet-runtime: drop
Date: Fri, 27 Dec 2024 17:59:12 +0000
Message-ID: <368599.patch.40df8af7db88@nixpkgs.nixlore.dev>
In-Reply-To: <368599@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599/commits/40df8af7db88a9771bb03938eb7bc5f773cc5ad8
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../flet-runtime/_setup_runtime.py            |  3 --
 .../python-modules/flet-runtime/default.nix   | 47 -------------------
 2 files changed, 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flet-runtime/_setup_runtime.py
 delete mode 100644 pkgs/development/python-modules/flet-runtime/default.nix

diff --git a/pkgs/development/python-modules/flet-runtime/_setup_runtime.py b/pkgs/development/python-modules/flet-runtime/_setup_runtime.py
deleted file mode 100644
index 3a25fb7b959a..000000000000
--- a/pkgs/development/python-modules/flet-runtime/_setup_runtime.py
+++ /dev/null
@@ -1,3 +0,0 @@
-import os
-if 'FLET_VIEW_PATH' not in os.environ:
-  os.environ["FLET_VIEW_PATH"] = "@flet-client-flutter@/bin"
diff --git a/pkgs/development/python-modules/flet-runtime/default.nix b/pkgs/development/python-modules/flet-runtime/default.nix
deleted file mode 100644
index d9679fdc4f45..000000000000
--- a/pkgs/development/python-modules/flet-runtime/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  flet-client-flutter,
-  poetry-core,
-  flet-core,
-  httpx,
-  oauthlib,
-}:
-
-buildPythonPackage rec {
-  pname = "flet-runtime";
-  inherit (flet-client-flutter) version src;
-
-  pyproject = true;
-
-  sourceRoot = "${src.name}/sdk/python/packages/flet-runtime";
-
-  postPatch = ''
-    substitute ${./_setup_runtime.py} src/flet_runtime/_setup_runtime.py \
-      --replace @flet-client-flutter@ ${flet-client-flutter}
-
-    echo -e "import flet_runtime._setup_runtime\n$(cat src/flet_runtime/__init__.py)" > src/flet_runtime/__init__.py
-  '';
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  pythonRelaxDeps = [ "httpx" ];
-
-  propagatedBuildInputs = [
-    flet-core
-    httpx
-    oauthlib
-  ];
-
-  pythonImportsCheck = [ "flet_runtime" ];
-
-  meta = {
-    changelog = "https://github.com/flet-dev/flet/releases/tag/v${version}";
-    description = "Base package for Flet desktop and Flet mobile";
-    homepage = "https://flet.dev/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ lucasew ];
-  };
-}
