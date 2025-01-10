From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepresence: fix compilation error
Date: Fri, 10 Jan 2025 10:28:56 +0000
Message-ID: <372616.patch.2776956ea567@nixpkgs.nixlore.dev>
In-Reply-To: <372616@nixpkgs.nixlore.dev>
References: <372616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372616/commits/2776956ea567b701d37c244f8de951024952ab82
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 pkgs/tools/networking/telepresence/default.nix   |  4 ++++
 .../networking/telepresence/fix-versioneer.patch | 16 ++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/tools/networking/telepresence/fix-versioneer.patch

diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
index 244b190fe60b..a02f6e5c9936 100644
--- a/pkgs/tools/networking/telepresence/default.nix
+++ b/pkgs/tools/networking/telepresence/default.nix
@@ -29,6 +29,10 @@ pythonPackages.buildPythonPackage rec {
     sha256 = "1ccc8bzcdxp6rh6llk7grcnmyc05fq7dz5w0mifdzjv3a473hsky";
   };
 
+  patches = [
+    ./fix-versioneer.patch
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   postInstall = ''
diff --git a/pkgs/tools/networking/telepresence/fix-versioneer.patch b/pkgs/tools/networking/telepresence/fix-versioneer.patch
new file mode 100644
index 000000000000..5d3e521f068f
--- /dev/null
+++ b/pkgs/tools/networking/telepresence/fix-versioneer.patch
@@ -0,0 +1,16 @@
+diff --git a/versioneer.py b/versioneer.py
+index 7e5bb402e..60d65ef76 100644
+--- a/versioneer.py
++++ b/versioneer.py
+@@ -339,9 +339,9 @@ def get_config_from_root(root):
+     # configparser.NoOptionError (if it lacks "VCS="). See the docstring at
+     # the top of versioneer.py for instructions on writing your setup.cfg .
+     setup_cfg = os.path.join(root, "setup.cfg")
+-    parser = configparser.SafeConfigParser()
++    parser = configparser.ConfigParser()
+     with open(setup_cfg, "r") as f:
+-        parser.readfp(f)
++        parser.read_file(f)
+     VCS = parser.get("versioneer", "VCS")  # mandatory
+
+     def get(parser, name):
