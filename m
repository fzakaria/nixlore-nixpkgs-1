From: "xyven1" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.easywebdav: init at 1.2.0
Date: Sun, 12 May 2024 01:23:44 +0000
Message-ID: <310975.patch.4a233ffae53c@nixpkgs.nixlore.dev>
In-Reply-To: <310975@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975/commits/4a233ffae53c3890da74e0940d1514f26f88dd13
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/easywebdav/default.nix     | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/easywebdav/default.nix

diff --git a/pkgs/development/python-modules/easywebdav/default.nix b/pkgs/development/python-modules/easywebdav/default.nix
new file mode 100644
index 000000000000..173c80419a30
--- /dev/null
+++ b/pkgs/development/python-modules/easywebdav/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools-scm,
+}:
+buildPythonPackage rec {
+  pname = "easywebdav";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-scziC+Fg81TusT7bQdr+mdjqsUnArpuzNfehRRj1X4U=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [ requests ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "easywebdav" ];
+
+  meta = {
+    description = "Straight-forward WebDAV client, implemented using Requests";
+    homepage = "https://github.com/amnong/easywebdav";
+    license = with lib.licenses; [ isc ];
+    maintainers = with lib.maintainers; [ xyven1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e5c695d03d59..0b9b558c8353 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4402,6 +4402,8 @@ self: super: with self; {
 
   easywatch = callPackage ../development/python-modules/easywatch { };
 
+  easywebdav = callPackage ../development/python-modules/easywebdav { };
+
   ebaysdk = callPackage ../development/python-modules/ebaysdk { };
 
   ebcdic = callPackage ../development/python-modules/ebcdic { };
