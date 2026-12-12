From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sphinx-lint: use python3Packages.sphinx-lint
Date: Sat, 12 Dec 2026 15:11:15 +0000
Message-ID: <601391.patch.f769e750d212@nixpkgs.nixlore.dev>
In-Reply-To: <601391@nixpkgs.nixlore.dev>
References: <601391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601391/commits/f769e750d212da4256e2ae7d0d1e56ee99b5e221
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f91ae19f25eb34253f944279c433b9dd073a548)
---
 pkgs/by-name/sp/sphinx-lint/package.nix | 42 ++-----------------------
 1 file changed, 2 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/sp/sphinx-lint/package.nix b/pkgs/by-name/sp/sphinx-lint/package.nix
index ceef5e37c016..8e1c50477d22 100644
--- a/pkgs/by-name/sp/sphinx-lint/package.nix
+++ b/pkgs/by-name/sp/sphinx-lint/package.nix
@@ -1,41 +1,3 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
+{ python3Packages }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "sphinx-lint";
-  version = "1.0.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "sphinx-contrib";
-    repo = "sphinx-lint";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Cg/14asXB1ivKSoGuLghne7kmQiXuimYTUqmdVqba6M=";
-  };
-
-  build-system = [
-    python3.pkgs.hatch-vcs
-    python3.pkgs.hatchling
-  ];
-
-  dependencies = with python3.pkgs; [
-    polib
-    regex
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-    pytest-cov-stub
-  ];
-
-  meta = {
-    description = "Check for stylistic and formal issues in .rst and .py files included in the documentation";
-    homepage = "https://github.com/sphinx-contrib/sphinx-lint";
-    license = lib.licenses.psfl;
-    maintainers = with lib.maintainers; [ doronbehar ];
-    mainProgram = "sphinx-lint";
-  };
-})
+python3Packages.toPythonApplication python3Packages.sphinx-lint
