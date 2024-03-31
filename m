From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "poetryPlugins.poetry-plugin-poeblix: init at 0.10.0"
Date: Sun, 31 Mar 2024 05:42:51 +0000
Message-ID: <300417.patch.2fb24b6940cc@nixpkgs.nixlore.dev>
In-Reply-To: <300417@nixpkgs.nixlore.dev>
References: <300417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300417/commits/2fb24b6940cc866400b6c9f08c4b6df63acd0dde
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6a3ecb0f6a13b7b6eef775596bcc16e49b817b31 because it
was packaged under a wrong name and tests were disabled.
---
 .../package-management/poetry/default.nix     |  1 -
 .../poetry/plugins/poetry-plugin-poeblix.nix  | 37 -------------------
 2 files changed, 38 deletions(-)
 delete mode 100644 pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix

diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index 415a2c0274d3..d7442d74674f 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -30,7 +30,6 @@ let
     poetry-audit-plugin = callPackage ./plugins/poetry-audit-plugin.nix { };
     poetry-plugin-export = callPackage ./plugins/poetry-plugin-export.nix { };
     poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
-    poetry-plugin-poeblix = callPackage ./plugins/poetry-plugin-poeblix.nix { };
   };
 
   # selector is a function mapping pythonPackages to a list of plugins
diff --git a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix
deleted file mode 100644
index 6e8cad3ef953..000000000000
--- a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, poetry-core
-}:
-
-buildPythonPackage rec {
-  pname = "poetry-plugin-poeblix";
-  version = "0.10.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "spoorn";
-    repo = "poeblix";
-    rev = "refs/tags/${version}";
-    hash = "sha256-TKadEOk9kM3ZYsQmE2ftzjHNGNKI17p0biMr+Nskigs=";
-  };
-
-  postPatch = ''
-    sed -i '/poetry =/d' pyproject.toml
-  '';
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  doCheck = false;
-  pythonImportsCheck = ["poeblix"];
-
-  meta = with lib; {
-    changelog = "https://github.com/spoorn/poeblix/releases/tag/${src.rev}";
-    description = "Poetry Plugin that adds various features that extend the poetry command such as building wheel files with locked dependencies, and validations of wheel/docker containers";
-    license = licenses.mit;
-    homepage = "https://github.com/spoorn/poeblix";
-    maintainers = with maintainers; [ hennk ];
-  };
-}
