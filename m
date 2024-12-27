From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.flet-core: drop
Date: Fri, 27 Dec 2024 17:59:11 +0000
Message-ID: <368599.patch.db8392889967@nixpkgs.nixlore.dev>
In-Reply-To: <368599@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599/commits/db83928899672362954af9b8510f9bb4f69be089
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/flet-core/default.nix      | 40 -------------------
 1 file changed, 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flet-core/default.nix

diff --git a/pkgs/development/python-modules/flet-core/default.nix b/pkgs/development/python-modules/flet-core/default.nix
deleted file mode 100644
index dd65e60e1329..000000000000
--- a/pkgs/development/python-modules/flet-core/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  flet-client-flutter,
-
-  # build-system
-  poetry-core,
-
-  # propagates
-  typing-extensions,
-  repath,
-}:
-
-buildPythonPackage rec {
-  pname = "flet-core";
-  inherit (flet-client-flutter) version src;
-  pyproject = true;
-
-  sourceRoot = "${src.name}/sdk/python/packages/flet-core";
-
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [
-    repath
-    typing-extensions
-  ];
-
-  doCheck = false;
-
-  meta = {
-    changelog = "https://github.com/flet-dev/flet/releases/tag/v${version}";
-    description = "Library is the foundation of Flet framework and is not intended to be used directly";
-    homepage = "https://flet.dev/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      heyimnova
-      lucasew
-    ];
-  };
-}
