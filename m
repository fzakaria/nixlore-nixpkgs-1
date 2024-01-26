From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copier: 8.1.0 -> 9.1.1
Date: Fri, 26 Jan 2024 22:31:52 +0000
Message-ID: <284126.patch.6f3a9fde2044@nixpkgs.nixlore.dev>
In-Reply-To: <284126@nixpkgs.nixlore.dev>
References: <284126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284126/commits/6f3a9fde2044d4881354179e1a5861076be08a39
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`copier` fails to build on current Nixpkgs because of a
dependency conflict with `pydantic` (the packaged version
of `pydantic` is too high for the constraints specified
by `copier`).

Updating `copier` to its current release version (9.1.1)
resolves this issue.
---
 pkgs/tools/misc/copier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/copier/default.nix b/pkgs/tools/misc/copier/default.nix
index c1e8568dfd50..e32538eefd23 100644
--- a/pkgs/tools/misc/copier/default.nix
+++ b/pkgs/tools/misc/copier/default.nix
@@ -2,7 +2,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "copier";
-  version = "8.1.0";
+  version = "9.1.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
@@ -13,7 +13,7 @@ python3.pkgs.buildPythonApplication rec {
     postFetch = ''
       rm $out/tests/demo/doc/ma*ana.txt
     '';
-    hash = "sha256-PxyXlmEZ9cqZgDWcdeNznEC4F1J4NFMiwy0D7g+YZUs=";
+    hash = "sha256-I2aeqzBC+xKK9/eizhQKZ3QbRhK9/Lw+9Z0L6G1/rds=";
   };
 
   POETRY_DYNAMIC_VERSIONING_BYPASS = version;
