From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyradio: migrate to by-name
Date: Mon, 02 Sep 2024 12:10:52 +0000
Message-ID: <338991.patch.a8fd5e26011d@nixpkgs.nixlore.dev>
In-Reply-To: <338991@nixpkgs.nixlore.dev>
References: <338991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338991/commits/a8fd5e26011debfff88171dcd91579a7a5fbae0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pyradio/default.nix | 53 ---------------------
 pkgs/by-name/py/pyradio/package.nix         | 53 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 53 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/audio/pyradio/default.nix
 create mode 100644 pkgs/by-name/py/pyradio/package.nix

diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
deleted file mode 100644
index 4c1077dd7571..000000000000
--- a/pkgs/applications/audio/pyradio/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
-, installShellFiles
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pyradio";
-  version = "0.9.3.11";
-
-  src = fetchFromGitHub {
-    owner = "coderholic";
-    repo = "pyradio";
-    rev = "refs/tags/${version}";
-    hash = "sha256-JvvnzIA5xhHgH87g0j60Ul0FHGhA88knsEFf1n2MQ84=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    dnspython
-    netifaces
-    psutil
-    python-dateutil
-    requests
-    rich
-  ];
-
-  postPatch = ''
-    # Disable update check
-    substituteInPlace pyradio/config \
-      --replace-fail "distro = None" "distro = NixOS"
-  '';
-
-  checkPhase = ''
-    $out/bin/pyradio --help
-  '';
-
-  postInstall = ''
-    installManPage *.1
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.coderholic.com/pyradio/";
-    description = "Curses based internet radio player";
-    mainProgram = "pyradio";
-    changelog = "https://github.com/coderholic/pyradio/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ contrun yayayayaka ];
-  };
-}
diff --git a/pkgs/by-name/py/pyradio/package.nix b/pkgs/by-name/py/pyradio/package.nix
new file mode 100644
index 000000000000..4c1077dd7571
--- /dev/null
+++ b/pkgs/by-name/py/pyradio/package.nix
@@ -0,0 +1,53 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, installShellFiles
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pyradio";
+  version = "0.9.3.11";
+
+  src = fetchFromGitHub {
+    owner = "coderholic";
+    repo = "pyradio";
+    rev = "refs/tags/${version}";
+    hash = "sha256-JvvnzIA5xhHgH87g0j60Ul0FHGhA88knsEFf1n2MQ84=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    dnspython
+    netifaces
+    psutil
+    python-dateutil
+    requests
+    rich
+  ];
+
+  postPatch = ''
+    # Disable update check
+    substituteInPlace pyradio/config \
+      --replace-fail "distro = None" "distro = NixOS"
+  '';
+
+  checkPhase = ''
+    $out/bin/pyradio --help
+  '';
+
+  postInstall = ''
+    installManPage *.1
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.coderholic.com/pyradio/";
+    description = "Curses based internet radio player";
+    mainProgram = "pyradio";
+    changelog = "https://github.com/coderholic/pyradio/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ contrun yayayayaka ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 874567167e1a..d2db860bf1f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16908,8 +16908,6 @@ with pkgs;
 
   pw-volume = callPackage ../tools/audio/pw-volume { };
 
-  pyradio = callPackage ../applications/audio/pyradio { };
-
   racket = callPackage ../development/interpreters/racket {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation;
   };
