From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] autotrash: include manpage
Date: Mon, 23 Sep 2024 02:44:05 +0000
Message-ID: <343855.patch.f11759d46f18@nixpkgs.nixlore.dev>
In-Reply-To: <343855@nixpkgs.nixlore.dev>
References: <343855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343855/commits/f11759d46f187f89c046dc478fccc04782071e83
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autotrash/default.nix           | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/autotrash/default.nix b/pkgs/development/python-modules/autotrash/default.nix
index 6c628b392535..7bcf1f9272e9 100644
--- a/pkgs/development/python-modules/autotrash/default.nix
+++ b/pkgs/development/python-modules/autotrash/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  pandoc,
+  installShellFiles,
   pytestCheckHook,
 }:
 
@@ -20,6 +22,13 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [
+    installShellFiles
+    pandoc
+  ];
+  postBuild = "make -C doc autotrash.1";
+  postInstall = "installManPage doc/autotrash.1";
+
   pythonImportsCheck = [ "autotrash" ];
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -27,7 +36,10 @@ buildPythonPackage rec {
     description = "Tool to automatically purge old trashed files";
     license = lib.licenses.gpl3Plus;
     homepage = "https://bneijt.nl/pr/autotrash";
-    maintainers = with lib.maintainers; [ sigmanificient ];
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      mithicspirit
+    ];
     mainProgram = "autotrash";
   };
 }
