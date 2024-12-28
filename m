From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.wandb: fix tests
Date: Sat, 28 Dec 2024 11:19:44 +0000
Message-ID: <368793.patch.40d09b4f3147@nixpkgs.nixlore.dev>
In-Reply-To: <368793@nixpkgs.nixlore.dev>
References: <368793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368793/commits/40d09b4f3147e89e10edab79748c6e0763e7db63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b30678dc7a94ccfcdec039ea1f86d767507aa18b)
---
 pkgs/development/python-modules/wandb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 321b42e7abfb..338809a6f97a 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -285,6 +285,9 @@ buildPythonPackage rec {
       "test_parse_project_path"
       "test_translates_azure_err_to_normal_err"
 
+      # tests assertion if filesystem is compressed
+      "test_artifact_file_cache_cleanup"
+
       # Tries to access a storage disk but there are none in the sandbox
       # psutil.test_disk_out() returns None
       "test_disk_in"
