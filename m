From: "James Adam" <44219367+therustycrab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hpfeeds: init at 3.1.0
Date: Sat, 09 Mar 2024 22:08:26 +0000
Message-ID: <294581.patch.1684ec6f04f5@nixpkgs.nixlore.dev>
In-Reply-To: <294581@nixpkgs.nixlore.dev>
References: <294581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294581/commits/1684ec6f04f5be7374d811a9015165f5224ccc4b
X-GitHub-Login: purefns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hpfeeds/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/hpfeeds/default.nix

diff --git a/pkgs/development/python-modules/hpfeeds/default.nix b/pkgs/development/python-modules/hpfeeds/default.nix
new file mode 100644
index 000000000000..cd10acde4c2c
--- /dev/null
+++ b/pkgs/development/python-modules/hpfeeds/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  # deps
+  aiohttp,
+  aiorun,
+  async-timeout,
+  attrs,
+  chardet,
+  idna,
+  idna-ssl,
+  multidict,
+  prometheus-client,
+  yarl,
+  wrapt,
+  ...
+}:
+
+buildPythonPackage rec {
+  pname = "hpfeeds";
+  version = "3.1.0";
+  format = "wheel";
+
+  src = fetchPypi rec {
+    inherit pname version format;
+    hash = "sha256-lI18P8b/8yu3/9t6Jop5usAvc+xlpIaRYwDv5ipDI/o=";
+    dist = python;
+    python = "py2.py3";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    aiorun
+    async-timeout
+    attrs
+    chardet
+    idna
+    idna-ssl
+    multidict
+    prometheus-client
+    yarl
+    wrapt
+  ];
+
+  meta = {
+    description = "Honeynet Project generic authenticated datafeed protocol";
+    homepage = "https://github.com/hpfeeds/hpfeeds";
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b90813500e44..2543305ff996 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5325,6 +5325,8 @@ self: super: with self; {
 
   hpccm = callPackage ../development/python-modules/hpccm { };
 
+  hpfeeds = callPackage ../development/python-modules/hpfeeds { };
+
   hpp-fcl = toPythonModule (pkgs.hpp-fcl.override {
     pythonSupport = true;
     python3Packages = self;
