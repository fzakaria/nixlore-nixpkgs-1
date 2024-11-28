From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] onionshare: move to by-name; refactor
Date: Thu, 28 Nov 2024 16:19:50 +0000
Message-ID: <359885.patch.0b75c4e176d8@nixpkgs.nixlore.dev>
In-Reply-To: <359885@nixpkgs.nixlore.dev>
References: <359885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359885/commits/0b75c4e176d8af0b7bca151bafcbc3f3b26a1cc1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/onionshare/default.nix         | 198 ------------------
 .../networking/onionshare/fix-paths-gui.patch |  61 ------
 .../networking/onionshare/fix-paths.patch     |  82 --------
 .../on/onionshare-gui/fix-paths-gui.patch     |  61 ++++++
 pkgs/by-name/on/onionshare-gui/package.nix    |  85 ++++++++
 pkgs/by-name/on/onionshare/fix-paths.patch    |  82 ++++++++
 pkgs/by-name/on/onionshare/package.nix        | 144 +++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 8 files changed, 372 insertions(+), 343 deletions(-)
 delete mode 100644 pkgs/applications/networking/onionshare/default.nix
 delete mode 100644 pkgs/applications/networking/onionshare/fix-paths-gui.patch
 delete mode 100644 pkgs/applications/networking/onionshare/fix-paths.patch
 create mode 100644 pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch
 create mode 100644 pkgs/by-name/on/onionshare-gui/package.nix
 create mode 100644 pkgs/by-name/on/onionshare/fix-paths.patch
 create mode 100644 pkgs/by-name/on/onionshare/package.nix

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
deleted file mode 100644
index 993fbdcbf9ae..000000000000
--- a/pkgs/applications/networking/onionshare/default.nix
+++ /dev/null
@@ -1,198 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  meek,
-  obfs4,
-  python3,
-  qt5,
-  snowflake,
-  substituteAll,
-  tor,
-}:
-
-let
-  version = "2.6.2";
-
-  src = fetchFromGitHub {
-    owner = "onionshare";
-    repo = "onionshare";
-    rev = "v${version}";
-    hash = "sha256-J8Hdriy8eWpHuMCI87a9a/zCR6xafM3A/Tkyom0Ktko=";
-  };
-
-  meta = with lib; {
-    description = "Securely and anonymously send and receive files";
-    longDescription = ''
-      OnionShare is an open source tool for securely and anonymously sending
-      and receiving files using Tor onion services. It works by starting a web
-      server directly on your computer and making it accessible as an
-      unguessable Tor web address that others can load in Tor Browser to
-      download files from you, or upload files to you. It doesn't require
-      setting up a separate server, using a third party file-sharing service,
-      or even logging into an account.
-
-      Unlike services like email, Google Drive, DropBox, WeTransfer, or nearly
-      any other way people typically send files to each other, when you use
-      OnionShare you don't give any companies access to the files that you're
-      sharing. So long as you share the unguessable web address in a secure way
-      (like pasting it in an encrypted messaging app), no one but you and the
-      person you're sharing with can access the files.
-    '';
-
-    homepage = "https://onionshare.org/";
-
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ bbjubjub ];
-  };
-in
-rec {
-  onionshare = python3.pkgs.buildPythonApplication {
-    pname = "onionshare-cli";
-    inherit version;
-    src = "${src}/cli";
-    patches = [
-      # hardcode store paths of dependencies
-      (substituteAll {
-        src = ./fix-paths.patch;
-        inherit
-          tor
-          meek
-          obfs4
-          snowflake
-          ;
-        inherit (tor) geoip;
-      })
-
-      # Remove distutils for Python 3.12 compatibility
-      # https://github.com/onionshare/onionshare/pull/1907
-      (fetchpatch {
-        url = "https://github.com/onionshare/onionshare/commit/1fb1a470df20d8a7576c8cf51213e5928528d59a.patch";
-        includes = [ "onionshare_cli/onion.py" ];
-        stripLen = 1;
-        hash = "sha256-4XkqaEhMhvj6PyMssnLfXRazdP4k+c9mMDveho7pWg8=";
-      })
-    ];
-    dependencies =
-      with python3.pkgs;
-      [
-        colorama
-        flask
-        flask-compress
-        flask-socketio
-        gevent-websocket
-        packaging
-        psutil
-        pycrypto
-        pynacl
-        pyside6
-        pysocks
-        qrcode
-        requests
-        setuptools
-        stem
-        unidecode
-        waitress
-        werkzeug
-      ]
-      ++ requests.optional-dependencies.socks;
-
-    buildInputs = [
-      obfs4
-      tor
-    ];
-
-    nativeCheckInputs = with python3.pkgs; [
-      pytestCheckHook
-    ];
-
-    preCheck = ''
-      # Tests use the home directory
-      export HOME="$(mktemp -d)"
-    '';
-
-    disabledTests =
-      lib.optionals stdenv.hostPlatform.isLinux [
-        "test_get_tor_paths_linux" # expects /usr instead of /nix/store
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        # requires meek-client which is not packaged
-        "test_get_tor_paths_darwin"
-        # on darwin (and only on darwin) onionshare attempts to discover
-        # user's *real* homedir via /etc/passwd, making it more painful
-        # to fake
-        "test_receive_mode_webhook"
-      ];
-
-    meta = meta // {
-      mainProgram = "onionshare-cli";
-    };
-  };
-
-  onionshare-gui = python3.pkgs.buildPythonApplication {
-    pname = "onionshare";
-    inherit version;
-    src = "${src}/desktop";
-    patches = [
-      # hardcode store paths of dependencies
-      (substituteAll {
-        src = ./fix-paths-gui.patch;
-        inherit
-          tor
-          meek
-          obfs4
-          snowflake
-          ;
-        inherit (tor) geoip;
-      })
-
-      # https://github.com/onionshare/onionshare/pull/1903
-      (fetchpatch {
-        url = "https://github.com/onionshare/onionshare/pull/1903/commits/f20db8fcbd18e51b58814ae8f98f3a7502b4f456.patch";
-        stripLen = 1;
-        hash = "sha256-wfIjdPhdUYAvbK5XyE1o2OtFOlJRj0X5mh7QQRjdyP0=";
-      })
-
-      # Remove distutils for Python 3.12 compatibility
-      # https://github.com/onionshare/onionshare/pull/1907
-      (fetchpatch {
-        url = "https://github.com/onionshare/onionshare/commit/1fb1a470df20d8a7576c8cf51213e5928528d59a.patch";
-        includes = [ "onionshare/update_checker.py" ];
-        stripLen = 1;
-        hash = "sha256-mRRj9cALZVHw86CgU17sp9EglKhkRRcGfROyQpsXVfU=";
-      })
-    ];
-
-    dependencies = with python3.pkgs; [
-      onionshare
-      pyside6
-      qrcode
-    ];
-
-    nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-    buildInputs = [ qt5.qtwayland ];
-
-    postInstall = ''
-      mkdir -p $out/share/{appdata,applications,icons}
-      cp $src/org.onionshare.OnionShare.desktop $out/share/applications
-      cp $src/org.onionshare.OnionShare.svg $out/share/icons
-      cp $src/org.onionshare.OnionShare.appdata.xml $out/share/appdata
-    '';
-
-    dontWrapQtApps = true;
-
-    preFixup = ''
-      makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-    '';
-
-    doCheck = false;
-
-    pythonImportsCheck = [ "onionshare" ];
-
-    meta = meta // {
-      mainProgram = "onionshare";
-    };
-  };
-}
diff --git a/pkgs/applications/networking/onionshare/fix-paths-gui.patch b/pkgs/applications/networking/onionshare/fix-paths-gui.patch
deleted file mode 100644
index 63bc3f68d3b1..000000000000
--- a/pkgs/applications/networking/onionshare/fix-paths-gui.patch
+++ /dev/null
@@ -1,61 +0,0 @@
---- a/onionshare/gui_common.py
-+++ b/onionshare/gui_common.py
-@@ -482,52 +482,12 @@ class GuiCommon:
-         }
- 
-     def get_tor_paths(self):
--        if self.common.platform == "Linux":
--            base_path = self.get_resource_path("tor")
--            if base_path and os.path.isdir(base_path):
--                self.common.log(
--                    "GuiCommon", "get_tor_paths", "using paths in resources"
--                )
--                tor_path = os.path.join(base_path, "tor")
--                tor_geo_ip_file_path = os.path.join(base_path, "geoip")
--                tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
--                obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
--                snowflake_file_path = os.path.join(base_path, "snowflake-client")
--                meek_client_file_path = os.path.join(base_path, "meek-client")
--            else:
--                # Fallback to looking in the path
--                self.common.log("GuiCommon", "get_tor_paths", "using paths from PATH")
--                tor_path = shutil.which("tor")
--                obfs4proxy_file_path = shutil.which("obfs4proxy")
--                snowflake_file_path = shutil.which("snowflake-client")
--                meek_client_file_path = shutil.which("meek-client")
--                prefix = os.path.dirname(os.path.dirname(tor_path))
--                tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
--                tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
--
--        if self.common.platform == "Windows":
--            base_path = self.get_resource_path("tor")
--            tor_path = os.path.join(base_path, "tor.exe")
--            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy.exe")
--            snowflake_file_path = os.path.join(base_path, "snowflake-client.exe")
--            meek_client_file_path = os.path.join(base_path, "meek-client.exe")
--            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
--            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
--        elif self.common.platform == "Darwin":
--            base_path = self.get_resource_path("tor")
--            tor_path = os.path.join(base_path, "tor")
--            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
--            snowflake_file_path = os.path.join(base_path, "snowflake-client")
--            meek_client_file_path = os.path.join(base_path, "meek-client")
--            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
--            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
--        elif self.common.platform == "BSD":
--            tor_path = "/usr/local/bin/tor"
--            tor_geo_ip_file_path = "/usr/local/share/tor/geoip"
--            tor_geo_ipv6_file_path = "/usr/local/share/tor/geoip6"
--            obfs4proxy_file_path = "/usr/local/bin/obfs4proxy"
--            meek_client_file_path = "/usr/local/bin/meek-client"
--            snowflake_file_path = "/usr/local/bin/snowflake-client"
-+        tor_path = "@tor@/bin/tor"
-+        tor_geo_ip_file_path = "@geoip@/share/tor/geoip"
-+        tor_geo_ipv6_file_path = "@geoip@/share/tor/geoip6"
-+        obfs4proxy_file_path = "@obfs4@/bin/obfs4proxy"
-+        meek_client_file_path = "@meek@/bin/meek-client"
-+        snowflake_file_path = "@snowflake@/bin/snowflake-client"
- 
-         return (
-             tor_path,
diff --git a/pkgs/applications/networking/onionshare/fix-paths.patch b/pkgs/applications/networking/onionshare/fix-paths.patch
deleted file mode 100644
index 62e69f927b56..000000000000
--- a/pkgs/applications/networking/onionshare/fix-paths.patch
+++ /dev/null
@@ -1,82 +0,0 @@
---- a/onionshare_cli/common.py
-+++ b/onionshare_cli/common.py
-@@ -318,73 +318,12 @@ class Common:
-         return path
- 
-     def get_tor_paths(self):
--        if self.platform == "Linux":
--            tor_path = shutil.which("tor")
--            if not tor_path:
--                raise CannotFindTor()
--            obfs4proxy_file_path = shutil.which("obfs4proxy")
--            snowflake_file_path = shutil.which("snowflake-client")
--            meek_client_file_path = shutil.which("meek-client")
--            prefix = os.path.dirname(os.path.dirname(tor_path))
--            tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
--            tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
--        elif self.platform == "Windows":
--            # In Windows, the Tor binaries are in the onionshare package, not the onionshare_cli package
--            base_path = self.get_resource_path("tor")
--            base_path = base_path.replace("onionshare_cli", "onionshare")
--            tor_path = os.path.join(base_path, "tor.exe")
--
--            # If tor.exe isn't there, mayber we're running from the source tree
--            if not os.path.exists(tor_path):
--                self.log(
--                    "Common", "get_tor_paths", f"Cannot find tor.exe at {tor_path}"
--                )
--                base_path = os.path.join(os.getcwd(), "onionshare", "resources", "tor")
--
--                tor_path = os.path.join(base_path, "tor.exe")
--                if not os.path.exists(tor_path):
--                    self.log(
--                        "Common", "get_tor_paths", f"Cannot find tor.exe at {tor_path}"
--                    )
--                    raise CannotFindTor()
--
--            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy.exe")
--            snowflake_file_path = os.path.join(base_path, "snowflake-client.exe")
--            meek_client_file_path = os.path.join(base_path, "meek-client.exe")
--            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
--            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
--
--        elif self.platform == "Darwin":
--            # Let's see if we have tor binaries in the onionshare GUI package
--            base_path = self.get_resource_path("tor")
--            base_path = base_path.replace("onionshare_cli", "onionshare")
--            tor_path = os.path.join(base_path, "tor")
--            if os.path.exists(tor_path):
--                obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
--                snowflake_file_path = os.path.join(base_path, "snowflake-client")
--                meek_client_file_path = os.path.join(base_path, "meek-client")
--                tor_geo_ip_file_path = os.path.join(base_path, "geoip")
--                tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
--            else:
--                # Fallback to looking in the path
--                tor_path = shutil.which("tor")
--                if not os.path.exists(tor_path):
--                    raise CannotFindTor()
--
--                obfs4proxy_file_path = shutil.which("obfs4proxy")
--                snowflake_file_path = shutil.which("snowflake-client")
--                meek_client_file_path = shutil.which("meek-client")
--                prefix = os.path.dirname(os.path.dirname(tor_path))
--                tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
--                tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
--
--        elif self.platform == "BSD":
--            tor_path = "/usr/local/bin/tor"
--            tor_geo_ip_file_path = "/usr/local/share/tor/geoip"
--            tor_geo_ipv6_file_path = "/usr/local/share/tor/geoip6"
--            obfs4proxy_file_path = "/usr/local/bin/obfs4proxy"
--            snowflake_file_path = "/usr/local/bin/snowflake-client"
--            meek_client_file_path = "/usr/local/bin/meek-client"
-+        tor_path = "@tor@/bin/tor"
-+        tor_geo_ip_file_path = "@geoip@/share/tor/geoip"
-+        tor_geo_ipv6_file_path = "@geoip@/share/tor/geoip6"
-+        obfs4proxy_file_path = "@obfs4@/bin/obfs4proxy"
-+        snowflake_file_path = "@snowflake@/bin/snowflake-client"
-+        meek_client_file_path = "@meek@/bin/meek-client"
- 
-         return (
-             tor_path,
diff --git a/pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch b/pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch
new file mode 100644
index 000000000000..63bc3f68d3b1
--- /dev/null
+++ b/pkgs/by-name/on/onionshare-gui/fix-paths-gui.patch
@@ -0,0 +1,61 @@
+--- a/onionshare/gui_common.py
++++ b/onionshare/gui_common.py
+@@ -482,52 +482,12 @@ class GuiCommon:
+         }
+ 
+     def get_tor_paths(self):
+-        if self.common.platform == "Linux":
+-            base_path = self.get_resource_path("tor")
+-            if base_path and os.path.isdir(base_path):
+-                self.common.log(
+-                    "GuiCommon", "get_tor_paths", "using paths in resources"
+-                )
+-                tor_path = os.path.join(base_path, "tor")
+-                tor_geo_ip_file_path = os.path.join(base_path, "geoip")
+-                tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
+-                obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
+-                snowflake_file_path = os.path.join(base_path, "snowflake-client")
+-                meek_client_file_path = os.path.join(base_path, "meek-client")
+-            else:
+-                # Fallback to looking in the path
+-                self.common.log("GuiCommon", "get_tor_paths", "using paths from PATH")
+-                tor_path = shutil.which("tor")
+-                obfs4proxy_file_path = shutil.which("obfs4proxy")
+-                snowflake_file_path = shutil.which("snowflake-client")
+-                meek_client_file_path = shutil.which("meek-client")
+-                prefix = os.path.dirname(os.path.dirname(tor_path))
+-                tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
+-                tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
+-
+-        if self.common.platform == "Windows":
+-            base_path = self.get_resource_path("tor")
+-            tor_path = os.path.join(base_path, "tor.exe")
+-            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy.exe")
+-            snowflake_file_path = os.path.join(base_path, "snowflake-client.exe")
+-            meek_client_file_path = os.path.join(base_path, "meek-client.exe")
+-            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
+-            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
+-        elif self.common.platform == "Darwin":
+-            base_path = self.get_resource_path("tor")
+-            tor_path = os.path.join(base_path, "tor")
+-            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
+-            snowflake_file_path = os.path.join(base_path, "snowflake-client")
+-            meek_client_file_path = os.path.join(base_path, "meek-client")
+-            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
+-            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
+-        elif self.common.platform == "BSD":
+-            tor_path = "/usr/local/bin/tor"
+-            tor_geo_ip_file_path = "/usr/local/share/tor/geoip"
+-            tor_geo_ipv6_file_path = "/usr/local/share/tor/geoip6"
+-            obfs4proxy_file_path = "/usr/local/bin/obfs4proxy"
+-            meek_client_file_path = "/usr/local/bin/meek-client"
+-            snowflake_file_path = "/usr/local/bin/snowflake-client"
++        tor_path = "@tor@/bin/tor"
++        tor_geo_ip_file_path = "@geoip@/share/tor/geoip"
++        tor_geo_ipv6_file_path = "@geoip@/share/tor/geoip6"
++        obfs4proxy_file_path = "@obfs4@/bin/obfs4proxy"
++        meek_client_file_path = "@meek@/bin/meek-client"
++        snowflake_file_path = "@snowflake@/bin/snowflake-client"
+ 
+         return (
+             tor_path,
diff --git a/pkgs/by-name/on/onionshare-gui/package.nix b/pkgs/by-name/on/onionshare-gui/package.nix
new file mode 100644
index 000000000000..85c3527522b0
--- /dev/null
+++ b/pkgs/by-name/on/onionshare-gui/package.nix
@@ -0,0 +1,85 @@
+{
+  python3Packages,
+  onionshare,
+  substituteAll,
+  meek,
+  obfs4,
+  snowflake,
+  tor,
+  fetchpatch,
+  qt5,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "onionshare";
+  inherit (onionshare)
+    src
+    version
+    build-system
+    pythonRelaxDeps
+    ;
+  pyproject = true;
+
+  sourceRoot = "${src.name}/desktop";
+
+  patches = [
+    # hardcode store paths of dependencies
+    (substituteAll {
+      src = ./fix-paths-gui.patch;
+      inherit
+        meek
+        obfs4
+        snowflake
+        tor
+        ;
+      inherit (tor) geoip;
+    })
+
+    # https://github.com/onionshare/onionshare/pull/1903
+    (fetchpatch {
+      url = "https://github.com/onionshare/onionshare/pull/1903/commits/f20db8fcbd18e51b58814ae8f98f3a7502b4f456.patch";
+      stripLen = 1;
+      hash = "sha256-wfIjdPhdUYAvbK5XyE1o2OtFOlJRj0X5mh7QQRjdyP0=";
+    })
+
+    # Remove distutils for Python 3.12 compatibility
+    # https://github.com/onionshare/onionshare/pull/1907
+    (fetchpatch {
+      url = "https://github.com/onionshare/onionshare/commit/1fb1a470df20d8a7576c8cf51213e5928528d59a.patch";
+      includes = [ "onionshare/update_checker.py" ];
+      stripLen = 1;
+      hash = "sha256-mRRj9cALZVHw86CgU17sp9EglKhkRRcGfROyQpsXVfU=";
+    })
+  ];
+
+  dependencies = with python3Packages; [
+    onionshare
+    pyside6
+    python-gnupg
+    qrcode
+  ];
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  buildInputs = [ qt5.qtwayland ];
+
+  postInstall = ''
+    mkdir -p $out/share/{appdata,applications,icons}
+    cp $src/desktop/org.onionshare.OnionShare.desktop $out/share/applications
+    cp $src/desktop/org.onionshare.OnionShare.svg $out/share/icons
+    cp $src/desktop/org.onionshare.OnionShare.appdata.xml $out/share/appdata
+  '';
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "onionshare" ];
+
+  meta = onionshare.meta // {
+    mainProgram = "onionshare";
+  };
+}
diff --git a/pkgs/by-name/on/onionshare/fix-paths.patch b/pkgs/by-name/on/onionshare/fix-paths.patch
new file mode 100644
index 000000000000..62e69f927b56
--- /dev/null
+++ b/pkgs/by-name/on/onionshare/fix-paths.patch
@@ -0,0 +1,82 @@
+--- a/onionshare_cli/common.py
++++ b/onionshare_cli/common.py
+@@ -318,73 +318,12 @@ class Common:
+         return path
+ 
+     def get_tor_paths(self):
+-        if self.platform == "Linux":
+-            tor_path = shutil.which("tor")
+-            if not tor_path:
+-                raise CannotFindTor()
+-            obfs4proxy_file_path = shutil.which("obfs4proxy")
+-            snowflake_file_path = shutil.which("snowflake-client")
+-            meek_client_file_path = shutil.which("meek-client")
+-            prefix = os.path.dirname(os.path.dirname(tor_path))
+-            tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
+-            tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
+-        elif self.platform == "Windows":
+-            # In Windows, the Tor binaries are in the onionshare package, not the onionshare_cli package
+-            base_path = self.get_resource_path("tor")
+-            base_path = base_path.replace("onionshare_cli", "onionshare")
+-            tor_path = os.path.join(base_path, "tor.exe")
+-
+-            # If tor.exe isn't there, mayber we're running from the source tree
+-            if not os.path.exists(tor_path):
+-                self.log(
+-                    "Common", "get_tor_paths", f"Cannot find tor.exe at {tor_path}"
+-                )
+-                base_path = os.path.join(os.getcwd(), "onionshare", "resources", "tor")
+-
+-                tor_path = os.path.join(base_path, "tor.exe")
+-                if not os.path.exists(tor_path):
+-                    self.log(
+-                        "Common", "get_tor_paths", f"Cannot find tor.exe at {tor_path}"
+-                    )
+-                    raise CannotFindTor()
+-
+-            obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy.exe")
+-            snowflake_file_path = os.path.join(base_path, "snowflake-client.exe")
+-            meek_client_file_path = os.path.join(base_path, "meek-client.exe")
+-            tor_geo_ip_file_path = os.path.join(base_path, "geoip")
+-            tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
+-
+-        elif self.platform == "Darwin":
+-            # Let's see if we have tor binaries in the onionshare GUI package
+-            base_path = self.get_resource_path("tor")
+-            base_path = base_path.replace("onionshare_cli", "onionshare")
+-            tor_path = os.path.join(base_path, "tor")
+-            if os.path.exists(tor_path):
+-                obfs4proxy_file_path = os.path.join(base_path, "obfs4proxy")
+-                snowflake_file_path = os.path.join(base_path, "snowflake-client")
+-                meek_client_file_path = os.path.join(base_path, "meek-client")
+-                tor_geo_ip_file_path = os.path.join(base_path, "geoip")
+-                tor_geo_ipv6_file_path = os.path.join(base_path, "geoip6")
+-            else:
+-                # Fallback to looking in the path
+-                tor_path = shutil.which("tor")
+-                if not os.path.exists(tor_path):
+-                    raise CannotFindTor()
+-
+-                obfs4proxy_file_path = shutil.which("obfs4proxy")
+-                snowflake_file_path = shutil.which("snowflake-client")
+-                meek_client_file_path = shutil.which("meek-client")
+-                prefix = os.path.dirname(os.path.dirname(tor_path))
+-                tor_geo_ip_file_path = os.path.join(prefix, "share/tor/geoip")
+-                tor_geo_ipv6_file_path = os.path.join(prefix, "share/tor/geoip6")
+-
+-        elif self.platform == "BSD":
+-            tor_path = "/usr/local/bin/tor"
+-            tor_geo_ip_file_path = "/usr/local/share/tor/geoip"
+-            tor_geo_ipv6_file_path = "/usr/local/share/tor/geoip6"
+-            obfs4proxy_file_path = "/usr/local/bin/obfs4proxy"
+-            snowflake_file_path = "/usr/local/bin/snowflake-client"
+-            meek_client_file_path = "/usr/local/bin/meek-client"
++        tor_path = "@tor@/bin/tor"
++        tor_geo_ip_file_path = "@geoip@/share/tor/geoip"
++        tor_geo_ipv6_file_path = "@geoip@/share/tor/geoip6"
++        obfs4proxy_file_path = "@obfs4@/bin/obfs4proxy"
++        snowflake_file_path = "@snowflake@/bin/snowflake-client"
++        meek_client_file_path = "@meek@/bin/meek-client"
+ 
+         return (
+             tor_path,
diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
new file mode 100644
index 000000000000..888509a59ad9
--- /dev/null
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+
+  # patches
+  substituteAll,
+  meek,
+  obfs4,
+  snowflake,
+  tor,
+
+  fetchpatch,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "onionshare-cli";
+  version = "2.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "onionshare";
+    repo = "onionshare";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-J8Hdriy8eWpHuMCI87a9a/zCR6xafM3A/Tkyom0Ktko=";
+  };
+
+  sourceRoot = "${src.name}/cli";
+
+  patches = [
+    # hardcode store paths of dependencies
+    (substituteAll {
+      src = ./fix-paths.patch;
+      inherit
+        meek
+        obfs4
+        snowflake
+        tor
+        ;
+      inherit (tor) geoip;
+    })
+
+    # Remove distutils for Python 3.12 compatibility
+    # https://github.com/onionshare/onionshare/pull/1907
+    (fetchpatch {
+      url = "https://github.com/onionshare/onionshare/commit/1fb1a470df20d8a7576c8cf51213e5928528d59a.patch";
+      includes = [ "onionshare_cli/onion.py" ];
+      stripLen = 1;
+      hash = "sha256-4XkqaEhMhvj6PyMssnLfXRazdP4k+c9mMDveho7pWg8=";
+    })
+  ];
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  pythonRelaxDeps = true;
+
+  dependencies =
+    with python3Packages;
+    [
+      cffi
+      click
+      colorama
+      cython
+      eventlet
+      flask
+      flask-compress
+      flask-socketio
+      gevent
+      gevent-websocket
+      packaging
+      psutil
+      pynacl
+      pysocks
+      qrcode
+      requests
+      setuptools
+      stem
+      unidecode
+      urllib3
+      waitress
+      werkzeug
+      wheel
+    ]
+    ++ requests.optional-dependencies.socks;
+
+  buildInputs = [
+    obfs4
+    tor
+  ];
+
+  nativeCheckInputs =
+    [
+      versionCheckHook
+    ]
+    ++ (with python3Packages; [
+      pytestCheckHook
+    ]);
+
+  preCheck = ''
+    # Tests use the home directory
+    export HOME="$(mktemp -d)"
+  '';
+
+  disabledTests =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      "test_get_tor_paths_linux" # expects /usr instead of /nix/store
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # requires meek-client which is not packaged
+      "test_get_tor_paths_darwin"
+      # on darwin (and only on darwin) onionshare attempts to discover
+      # user's *real* homedir via /etc/passwd, making it more painful
+      # to fake
+      "test_receive_mode_webhook"
+    ];
+
+  meta = {
+    description = "Securely and anonymously send and receive files";
+    longDescription = ''
+      OnionShare is an open source tool for securely and anonymously sending
+      and receiving files using Tor onion services. It works by starting a web
+      server directly on your computer and making it accessible as an
+      unguessable Tor web address that others can load in Tor Browser to
+      download files from you, or upload files to you. It doesn't require
+      setting up a separate server, using a third party file-sharing service,
+      or even logging into an account.
+
+      Unlike services like email, Google Drive, DropBox, WeTransfer, or nearly
+      any other way people typically send files to each other, when you use
+      OnionShare you don't give any companies access to the files that you're
+      sharing. So long as you share the unguessable web address in a secure way
+      (like pasting it in an encrypted messaging app), no one but you and the
+      person you're sharing with can access the files.
+    '';
+    homepage = "https://onionshare.org/";
+    changelog = "https://github.com/onionshare/onionshare/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ bbjubjub ];
+    mainProgram = "onionshare-cli";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b088f38c580..487cedd66be1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15167,8 +15167,6 @@ with pkgs;
 
   omegat = callPackage ../applications/misc/omegat.nix { };
 
-  inherit (callPackage ../applications/networking/onionshare { }) onionshare onionshare-gui;
-
   openambit = qt5.callPackage ../applications/misc/openambit { };
 
   openbox-menu = callPackage ../applications/misc/openbox-menu {
