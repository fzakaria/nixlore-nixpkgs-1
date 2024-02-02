From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python311Packages.flufl-i18n: rename from flufl_i18n
Date: Fri, 02 Feb 2024 18:45:57 +0000
Message-ID: <285868.patch.97e79119f2b9@nixpkgs.nixlore.dev>
In-Reply-To: <285868@nixpkgs.nixlore.dev>
References: <285868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285868/commits/97e79119f2b95c36f50617d7c46fb055513d2b8c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flufl/i18n.nix | 5 +++--
 pkgs/servers/mail/mailman/package.nix          | 2 +-
 pkgs/top-level/python-aliases.nix              | 1 +
 pkgs/top-level/python-packages.nix             | 2 +-
 4 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flufl/i18n.nix b/pkgs/development/python-modules/flufl/i18n.nix
index 57a33e233cf6..e749c10e00e2 100644
--- a/pkgs/development/python-modules/flufl/i18n.nix
+++ b/pkgs/development/python-modules/flufl/i18n.nix
@@ -6,7 +6,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "flufl.i18n";
+  pname = "flufl-i18n";
   version = "4.1.1";
   format = "pyproject";
 
@@ -18,7 +18,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "flufl.i18n" ];
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "flufl.i18n";
+    inherit version;
     hash = "sha256-wKz6aggkJ9YBJ+o75XjC4Ddnn+Zi9hlYDnliwTc7DNs=";
   };
 
diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
index 10c743cb3cdb..9a082040c96c 100644
--- a/pkgs/servers/mail/mailman/package.nix
+++ b/pkgs/servers/mail/mailman/package.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     dnspython
     falcon
     flufl-bounce
-    flufl_i18n
+    flufl-i18n
     flufl-lock
     gunicorn
     lazr-config
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1c25eb788326..3cb2e1318531 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -166,6 +166,7 @@ mapAliases ({
   flask_wtf = flask-wtf; # added 2022-05-24
   flowlogs_reader = flowlogs-reader; # added 2024-01-03
   flufl_bounce = flufl-bounce; # added 2023-11-03
+  flufl_i18n = flufl-i18n; # added 2023-11-03
   flufl_lock = flufl-lock; # added 2023-11-03
   FormEncode = formencode; # added 2023-02-19
   foundationdb51 = throw "foundationdb51 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5bbf1af2d4d4..04e17572a7ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4259,7 +4259,7 @@ self: super: with self; {
 
   flufl-bounce = callPackage ../development/python-modules/flufl/bounce.nix { };
 
-  flufl_i18n = callPackage ../development/python-modules/flufl/i18n.nix { };
+  flufl-i18n = callPackage ../development/python-modules/flufl/i18n.nix { };
 
   flufl-lock = callPackage ../development/python-modules/flufl/lock.nix { };
 
