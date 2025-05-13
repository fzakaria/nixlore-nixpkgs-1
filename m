From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] python312Packages.gto: use `writableTmpDirAsHomeHook`
Date: Tue, 13 May 2025 06:13:46 +0000
Message-ID: <406679.patch.765735758484@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/7657357584844ad128faf03228b69933e62c7d57
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index 5251b6e88c87..c37cd79b9f9d 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -13,6 +13,7 @@
   pytestCheckHook,
   gitMinimal,
   gitSetupHook,
+  writableTmpDirAsHomeHook,
   pythonOlder,
   rich,
   ruamel-yaml,
@@ -63,11 +64,10 @@ buildPythonPackage rec {
     pytest-test-utils
     pytestCheckHook
     gitSetupHook
+    writableTmpDirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     # _pygit2.GitError: OpenSSL error: failed to load certificates: error:00000000:lib(0)::reason(0)
     export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
