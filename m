From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyload-ng: apply patches for CVE-2024-22416
Date: Sat, 24 Feb 2024 11:45:55 +0000
Message-ID: <291119.patch.bf578003b11b@nixpkgs.nixlore.dev>
In-Reply-To: <291119@nixpkgs.nixlore.dev>
References: <291119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291119/commits/bf578003b11b55c41269653c645e4f012d08fca3
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that no changelogs are provided and that the versions are not
tagged in upstream repository it is a bit hard to evaluate if we can
backport the upgrades directly. The patches for the security issue are
small so this seems a less risky way.
---
 .../networking/pyload-ng/CVE-2024-22416.patch | 74 +++++++++++++++++++
 .../networking/pyload-ng/default.nix          |  6 +-
 2 files changed, 78 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/pyload-ng/CVE-2024-22416.patch

diff --git a/pkgs/applications/networking/pyload-ng/CVE-2024-22416.patch b/pkgs/applications/networking/pyload-ng/CVE-2024-22416.patch
new file mode 100644
index 000000000000..b53b15e698a0
--- /dev/null
+++ b/pkgs/applications/networking/pyload-ng/CVE-2024-22416.patch
@@ -0,0 +1,74 @@
+From 63b26a03dfa91fda47783a1a02ed5ae1f41433d3 Mon Sep 17 00:00:00 2001
+From: GammaC0de <gammac0de@users.noreply.github.com>
+Date: Thu, 18 Jan 2024 00:56:58 +0200
+Subject: [PATCH 1/2] fix GHSA-pgpj-v85q-h5fm security advisory
+
+(cherry picked from commit c7cdc18ad9134a75222974b39e8b427c4af845fc)
+---
+ setup.cfg                        | 7 +++----
+ src/pyload/webui/app/__init__.py | 1 +
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/setup.cfg b/setup.cfg
+index b168fa1ff..dde44a869 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -53,13 +53,12 @@ package_dir =
+ 	= src
+ install_requires = 
+ 	Cheroot~=8.4
+-	Flask;python_version<"3.8"
+-	Flask~=2.3.0;python_version>="3.8"
++	Flask
+ 	Flask-Babel~=1.0
+ 	Flask-Caching~=1.9
+ 	Flask-Compress~=1.8
+-	Flask-Session~=0.3;python_version<"3.7"
+-	Flask-Session2~=1.3;python_version>="3.7"
++	Flask-Session~=0.4.1;python_version<"3.7"
++	Flask-Session;python_version>="3.7"
+ 	Flask-Themes2~=1.0
+ 	bitmath~=1.3
+ 	cryptography>=35.0.0
+diff --git a/src/pyload/webui/app/__init__.py b/src/pyload/webui/app/__init__.py
+index 2c9226b1c..7f4ecf016 100644
+--- a/src/pyload/webui/app/__init__.py
++++ b/src/pyload/webui/app/__init__.py
+@@ -112,6 +112,7 @@ class App:
+         app.config["SESSION_FILE_DIR"] = cache_path
+         app.config["SESSION_TYPE"] = "filesystem"
+         app.config["SESSION_COOKIE_NAME"] = "pyload_session"
++        app.config["SESSION_COOKIE_SAMESITE"] = "None"
+         app.config["SESSION_COOKIE_SECURE"] = app.config["PYLOAD_API"].get_config_value("webui", "use_ssl")
+         app.config["SESSION_PERMANENT"] = False
+ 
+-- 
+2.43.2
+
+
+From d727404b2de55337a92261cc2100d79e5c68945a Mon Sep 17 00:00:00 2001
+From: GammaC0de <gammac0de@users.noreply.github.com>
+Date: Thu, 18 Jan 2024 01:11:24 +0200
+Subject: [PATCH 2/2] fix GHSA-pgpj-v85q-h5fm security advisory (2)
+
+(cherry picked from commit 1374c824271cb7e927740664d06d2e577624ca3e)
+---
+ src/pyload/webui/app/__init__.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/pyload/webui/app/__init__.py b/src/pyload/webui/app/__init__.py
+index 7f4ecf016..3e2933f0e 100644
+--- a/src/pyload/webui/app/__init__.py
++++ b/src/pyload/webui/app/__init__.py
+@@ -112,7 +112,7 @@ class App:
+         app.config["SESSION_FILE_DIR"] = cache_path
+         app.config["SESSION_TYPE"] = "filesystem"
+         app.config["SESSION_COOKIE_NAME"] = "pyload_session"
+-        app.config["SESSION_COOKIE_SAMESITE"] = "None"
++        app.config["SESSION_COOKIE_SAMESITE"] = "Strict"
+         app.config["SESSION_COOKIE_SECURE"] = app.config["PYLOAD_API"].get_config_value("webui", "use_ssl")
+         app.config["SESSION_PERMANENT"] = False
+ 
+-- 
+2.43.2
+
diff --git a/pkgs/applications/networking/pyload-ng/default.nix b/pkgs/applications/networking/pyload-ng/default.nix
index ebe4db46aba0..393b5b5aee70 100644
--- a/pkgs/applications/networking/pyload-ng/default.nix
+++ b/pkgs/applications/networking/pyload-ng/default.nix
@@ -10,11 +10,13 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-pcbJc23Fylh/JoWRmbZmC8xUzUqh2ej6gT+B2w8DHFQ=";
   };
 
+  patches = [
+    ./CVE-2024-22416.patch
+  ];
+
   postPatch = ''
     # relax version bounds
     sed -i 's/\([A-z0-9]*\)~=.*$/\1/' setup.cfg
-    # not sure what Flask-Session2 is but flask-session works just fine
-    sed -i '/Flask-Session2/d' setup.cfg
   '';
 
   propagatedBuildInputs = with python3.pkgs; [
