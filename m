From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycli: enable fixed test
Date: Fri, 19 Apr 2024 04:54:40 +0000
Message-ID: <305233.patch.1d984ce7ce7e@nixpkgs.nixlore.dev>
In-Reply-To: <305233@nixpkgs.nixlore.dev>
References: <305233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305233/commits/1d984ce7ce7e63fc3b45d76f10e1ce1471906cc9
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dbcli/mycli/issues/1103 was resolved in v1.27.0 of
mycli, so there's no reason to skip this test anymore.
---
 pkgs/tools/admin/mycli/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
index 36fc0ff4a3b3..15600c325561 100644
--- a/pkgs/tools/admin/mycli/default.nix
+++ b/pkgs/tools/admin/mycli/default.nix
@@ -42,13 +42,6 @@ buildPythonApplication rec {
     "mycli/packages/paramiko_stub/__init__.py"
   ];
 
-  disabledTests = [
-    # Note: test_auto_escaped_col_names is currently failing due to a bug upstream.
-    # TODO: re-enable this test once there is a fix upstream. See
-    # https://github.com/dbcli/mycli/issues/1103 for details.
-    "test_auto_escaped_col_names"
-  ];
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace "cryptography == 36.0.2" "cryptography"
