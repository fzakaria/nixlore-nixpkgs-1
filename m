From: "Benedikt Tissot" <benedikt@tissot.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduvpn-client: init at 4.2.0
Date: Fri, 05 Jan 2024 19:58:32 +0000
Message-ID: <278995.patch.5c2ae43a0639@nixpkgs.nixlore.dev>
In-Reply-To: <278995@nixpkgs.nixlore.dev>
References: <278995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278995/commits/5c2ae43a06395bee02629e574280ee4347cd4e1c
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduvpn-client/package.nix | 99 +++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/ed/eduvpn-client/package.nix

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
new file mode 100644
index 000000000000..6d7f82dae780
--- /dev/null
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -0,0 +1,99 @@
+{ lib, fetchurl
+, go
+, libsecret
+, libnotify
+, networkmanager
+, gtk3
+, gobject-introspection
+, python3Packages
+, wrapGAppsHook
+, pango
+}:
+let
+  eduvpn-common = python3Packages.buildPythonPackage rec {
+    pname = "eduvpn-common";
+    version = "1.2.0";
+    src = fetchurl {
+      url = "https://github.com/eduvpn/eduvpn-common/releases/download/1.2.0/eduvpn-common-1.2.0.tar.xz";
+      sha256 = "sha256-CqpOgvGGD6pW03fvKUzgoeCz6YgnzuYK2u5Zbw+/Ks4=";
+    };
+
+    format = "pyproject";
+
+    nativeBuildInputs = [
+      go
+    ];
+
+    propagatedBuildInputs = with python3Packages; [
+      wheel
+      pip
+      setuptools
+    ];
+
+    pythonImportsCheck = [ "eduvpn_common" ];
+
+    preBuild = ''
+      HOME="$(mktemp -d)"
+      GOFLAGS="-tags=release" make
+      export EXPORTS_PATH=$(pwd)/exports
+      cd wrappers/python
+    '';
+
+    meta = {
+      description = "Code to be shared between eduVPN clients";
+      homepage = "https://github.com/eduvpn/eduvpn-common";
+      changelog = "https://github.com/eduvpn/eduvpn-common/blob/${version}/CHANGES.md";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ benneti ];
+    };
+  };
+in python3Packages.buildPythonApplication rec {
+  pname = "eduvpn-client";
+  version = "4.2.0";
+  src = fetchurl {
+    url = "https://github.com/eduvpn/python-eduvpn-client/releases/download/4.2.0/python-eduvpn-client-4.2.0.tar.xz";
+    sha256 = "sha256-W5z0ykrwWANZmW+lQt6m+BmYPI0cutsamx8V2JrpeHA=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    networkmanager
+    libsecret
+    libnotify
+    pango
+    gtk3
+    wrapGAppsHook
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    eduvpn-common
+    pycodestyle pytest
+    pygobject3
+    pynacl
+    dbus-python
+    requests-oauthlib
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}"
+    )
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/${python3Packages.python.sitePackages}/eduvpn/utils.py --replace '/usr/local' "$out"
+  '';
+
+  meta = {
+    description = "Linux client for eduVPN";
+    homepage = "https://github.com/eduvpn/python-eduvpn-client";
+    changelog = "https://github.com/eduvpn/python-eduvpn-client/blob/${version}/CHANGES.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ benneti ];
+    mainProgram = "eduvpn-gui";
+    platforms = lib.platforms.linux;
+  };
+}
