From: "imlonghao" <git@imlonghao.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] borgmatic: add enableApprise attr
Date: Sat, 09 Mar 2024 06:43:45 +0000
Message-ID: <294442.patch.a14d291cca87@nixpkgs.nixlore.dev>
In-Reply-To: <294442@nixpkgs.nixlore.dev>
References: <294442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294442/commits/a14d291cca87203666e694e4dac18aec7744b34b
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/borgmatic/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
index 8a55cef2b9d2..cc7b0cdbb0e1 100644
--- a/pkgs/tools/backup/borgmatic/default.nix
+++ b/pkgs/tools/backup/borgmatic/default.nix
@@ -2,6 +2,7 @@
   borgbackup,
   borgmatic,
   coreutils,
+  enableApprise ? false,
   enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   fetchPypi,
   installShellFiles,
@@ -21,7 +22,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-WYs7wiwZ1TvTdeUpWv7FbREXWfdGcYRarP4FXFOfp0Y=";
   };
 
-  nativeCheckInputs = with python3Packages; [ flexmock pytestCheckHook pytest-cov ] ++ optional-dependencies.apprise;
+  nativeCheckInputs = with python3Packages; [ flexmock pytestCheckHook pytest-cov apprise ];
 
   # - test_borgmatic_version_matches_news_version
   # The file NEWS not available on the pypi source, and this test is useless
@@ -39,11 +40,7 @@ python3Packages.buildPythonApplication rec {
     requests
     ruamel-yaml
     setuptools
-  ];
-
-  optional-dependencies = {
-    apprise = [ python3Packages.apprise ];
-  };
+  ] ++ lib.optional enableApprise apprise;
 
   postInstall = ''
     installShellCompletion --cmd borgmatic \
