From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/34] python312Packages.gto: use `gitSetupHook` and `writableTmpDirAsHomeHook`
Date: Tue, 13 May 2025 06:13:45 +0000
Message-ID: <406679.patch.c1cf76aaef18@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/c1cf76aaef1880dddc160403687597d2263ebf47
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gto/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index 411804fe201c..5251b6e88c87 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -6,12 +6,13 @@
   fetchFromGitHub,
   freezegun,
   funcy,
-  gitMinimal,
   pydantic,
   pytest-cov-stub,
   pytest-mock,
   pytest-test-utils,
   pytestCheckHook,
+  gitMinimal,
+  gitSetupHook,
   pythonOlder,
   rich,
   ruamel-yaml,
@@ -61,14 +62,12 @@ buildPythonPackage rec {
     pytest-mock
     pytest-test-utils
     pytestCheckHook
+    gitSetupHook
   ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
 
-    git config --global user.email "nobody@example.com"
-    git config --global user.name "Nobody"
-
     # _pygit2.GitError: OpenSSL error: failed to load certificates: error:00000000:lib(0)::reason(0)
     export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
