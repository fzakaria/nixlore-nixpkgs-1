From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netexec: migrate to by-name
Date: Thu, 10 Apr 2025 09:25:20 +0000
Message-ID: <397631.patch.9589938fa52c@nixpkgs.nixlore.dev>
In-Reply-To: <397631@nixpkgs.nixlore.dev>
References: <397631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397631/commits/9589938fa52cbcb06caed88467ca0311fd99e254
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netexec/package.nix     | 113 ++++++++++++++++++++++++
 pkgs/tools/security/netexec/default.nix | 113 ------------------------
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 113 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/by-name/ne/netexec/package.nix
 delete mode 100644 pkgs/tools/security/netexec/default.nix

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
new file mode 100644
index 000000000000..0b7913cd8657
--- /dev/null
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+}:
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      impacket = super.impacket.overridePythonAttrs {
+        version = "0.12.0.dev1-unstable-2023-11-30";
+        src = fetchFromGitHub {
+          owner = "Pennyw0rth";
+          repo = "impacket";
+          rev = "d370e6359a410063b2c9c68f6572c3b5fb178a38";
+          hash = "sha256-Jozn4lKAnLQ2I53+bx0mFY++OH5P4KyqVmrS5XJUY3E=";
+        };
+        # Fix version to be compliant with Python packaging rules
+        postPatch = ''
+          substituteInPlace setup.py \
+            --replace 'version="{}.{}.{}.{}{}"' 'version="{}.{}.{}"'
+        '';
+      };
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "netexec";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Pennyw0rth";
+    repo = "NetExec";
+    tag = "v${version}";
+    hash = "sha256-Pub7PAw6CTN4c/PHTPE9KcnDR2a6hSza1ODp3EWMOH0=";
+  };
+
+  pythonRelaxDeps = true;
+
+  pythonRemoveDeps = [
+    # Fail to detect dev version requirement
+    "neo4j"
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '{ git = "https://github.com/fortra/impacket.git" }' '"*"' \
+      --replace-fail '{ git = "https://github.com/Pennyw0rth/NfsClient" }' '"*"'
+  '';
+
+  build-system = with python.pkgs; [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = with python.pkgs; [
+    aardwolf
+    aioconsole
+    aiosqlite
+    argcomplete
+    asyauth
+    beautifulsoup4
+    bloodhound-py
+    dploot
+    dsinternals
+    impacket
+    lsassy
+    masky
+    minikerberos
+    msgpack
+    msldap
+    neo4j
+    paramiko
+    pyasn1-modules
+    pylnk3
+    pynfsclient
+    pypsrp
+    pypykatz
+    python-dateutil
+    python-libnmap
+    pywerview
+    requests
+    rich
+    sqlalchemy
+    termcolor
+    terminaltables
+    xmltodict
+  ];
+
+  nativeCheckInputs = with python.pkgs; [ pytestCheckHook ];
+
+  # Tests no longer works out-of-box with 1.3.0
+  doCheck = false;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = {
+    description = "Network service exploitation tool (maintained fork of CrackMapExec)";
+    homepage = "https://github.com/Pennyw0rth/NetExec";
+    changelog = "https://github.com/Pennyw0rth/NetExec/releases/tag/v${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ vncsb ];
+    mainProgram = "nxc";
+    # FIXME: failing fixupPhase:
+    # $ Rewriting #!/nix/store/<hash>-python3-3.11.7/bin/python3.11 to #!/nix/store/<hash>-python3-3.11.7
+    # $ /nix/store/<hash>-wrap-python-hook/nix-support/setup-hook: line 65: 47758 Killed: 9               sed -i "$f" -e "1 s^#!/nix/store/<hash>-python3-3.11.7^#!/nix/store/<hash>-python3-3.11.7^"
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/tools/security/netexec/default.nix b/pkgs/tools/security/netexec/default.nix
deleted file mode 100644
index 0b7913cd8657..000000000000
--- a/pkgs/tools/security/netexec/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-}:
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      impacket = super.impacket.overridePythonAttrs {
-        version = "0.12.0.dev1-unstable-2023-11-30";
-        src = fetchFromGitHub {
-          owner = "Pennyw0rth";
-          repo = "impacket";
-          rev = "d370e6359a410063b2c9c68f6572c3b5fb178a38";
-          hash = "sha256-Jozn4lKAnLQ2I53+bx0mFY++OH5P4KyqVmrS5XJUY3E=";
-        };
-        # Fix version to be compliant with Python packaging rules
-        postPatch = ''
-          substituteInPlace setup.py \
-            --replace 'version="{}.{}.{}.{}{}"' 'version="{}.{}.{}"'
-        '';
-      };
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "netexec";
-  version = "1.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Pennyw0rth";
-    repo = "NetExec";
-    tag = "v${version}";
-    hash = "sha256-Pub7PAw6CTN4c/PHTPE9KcnDR2a6hSza1ODp3EWMOH0=";
-  };
-
-  pythonRelaxDeps = true;
-
-  pythonRemoveDeps = [
-    # Fail to detect dev version requirement
-    "neo4j"
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '{ git = "https://github.com/fortra/impacket.git" }' '"*"' \
-      --replace-fail '{ git = "https://github.com/Pennyw0rth/NfsClient" }' '"*"'
-  '';
-
-  build-system = with python.pkgs; [
-    poetry-core
-    poetry-dynamic-versioning
-  ];
-
-  dependencies = with python.pkgs; [
-    aardwolf
-    aioconsole
-    aiosqlite
-    argcomplete
-    asyauth
-    beautifulsoup4
-    bloodhound-py
-    dploot
-    dsinternals
-    impacket
-    lsassy
-    masky
-    minikerberos
-    msgpack
-    msldap
-    neo4j
-    paramiko
-    pyasn1-modules
-    pylnk3
-    pynfsclient
-    pypsrp
-    pypykatz
-    python-dateutil
-    python-libnmap
-    pywerview
-    requests
-    rich
-    sqlalchemy
-    termcolor
-    terminaltables
-    xmltodict
-  ];
-
-  nativeCheckInputs = with python.pkgs; [ pytestCheckHook ];
-
-  # Tests no longer works out-of-box with 1.3.0
-  doCheck = false;
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  meta = {
-    description = "Network service exploitation tool (maintained fork of CrackMapExec)";
-    homepage = "https://github.com/Pennyw0rth/NetExec";
-    changelog = "https://github.com/Pennyw0rth/NetExec/releases/tag/v${version}";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ vncsb ];
-    mainProgram = "nxc";
-    # FIXME: failing fixupPhase:
-    # $ Rewriting #!/nix/store/<hash>-python3-3.11.7/bin/python3.11 to #!/nix/store/<hash>-python3-3.11.7
-    # $ /nix/store/<hash>-wrap-python-hook/nix-support/setup-hook: line 65: 47758 Killed: 9               sed -i "$f" -e "1 s^#!/nix/store/<hash>-python3-3.11.7^#!/nix/store/<hash>-python3-3.11.7^"
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad4ad32cc674..a92e18259565 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4181,8 +4181,6 @@ with pkgs;
 
   nanoemoji = with python3Packages; toPythonApplication nanoemoji;
 
-  netexec = callPackage ../tools/security/netexec { };
-
   netdata = callPackage ../tools/system/netdata {
     protobuf = protobuf_21;
   };
