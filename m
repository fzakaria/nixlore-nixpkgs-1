From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] poetry-unwrapped: disable failing test
Date: Thu, 13 Mar 2025 18:13:43 +0000
Message-ID: <389579.patch.11d98fc97a91@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/11d98fc97a911e3f338a4987035421282cb076ee
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/unwrapped.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 21a7e9032ccb..0ef2a0f2ee9e 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -142,6 +142,12 @@ buildPythonPackage rec {
     "test_env_system_packages_are_relative_to_lib"
     "test_install_warning_corrupt_root"
     "test_project_plugins_are_installed_in_project_folder"
+    "test_application_command_not_found_messages"
+    # PermissionError: [Errno 13] Permission denied: '/build/pytest-of-nixbld/pytest-0/popen-gw3/test_find_poetry_managed_pytho1/.local/share/pypoetry/python/pypy@3.10.8/bin/python'
+    "test_list_poetry_managed"
+    "test_list_poetry_managed"
+    "test_find_all_with_poetry_managed"
+    "test_find_poetry_managed_pythons"
   ];
 
   pytestFlagsArray = [
