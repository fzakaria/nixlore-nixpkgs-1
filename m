From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] carburetor: init at 5.0.0
Date: Mon, 06 May 2024 20:29:37 +0000
Message-ID: <309642.patch.d5af8a049f00@nixpkgs.nixlore.dev>
In-Reply-To: <309642@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642/commits/d5af8a049f009399e3effd0092f6a44b81318f0e
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carburetor/package.nix | 76 ++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ca/carburetor/package.nix

diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
new file mode 100644
index 000000000000..9df7fcaa6f5a
--- /dev/null
+++ b/pkgs/by-name/ca/carburetor/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitLab,
+  fetchpatch2,
+  python3Packages,
+  appstream,
+  desktop-file-utils,
+  gobject-introspection,
+  pkg-config,
+  meson,
+  wrapGAppsHook4,
+  libadwaita,
+  tractor,
+}:
+let
+  # This package should be updated together with pkgs/by-name/tr/tractor/package.nix
+  version = "5.0.0";
+in
+python3Packages.buildPythonApplication {
+
+  pname = "carburetor";
+  inherit version;
+
+  pyproject = false;
+
+  src = fetchFromGitLab {
+    domain = "framagit.org";
+    owner = "tractor";
+    repo = "carburetor";
+    tag = version;
+    hash = "sha256-Z67bqjogPz5sz6JwM68z1jsaqvRBAOMDeBLcyLo+QLY=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://framagit.org/tractor/carburetor/-/commit/620b70288942497abc20ad26c043b593f66e9e3b.diff";
+      hash = "sha256-oFKLjvu+fwgyU4FIUb2K8jwXOP34P3pEazOhofwveJw=";
+    })
+  ];
+
+  build-system = [
+    meson
+    python3Packages.meson-python
+  ];
+
+  nativeBuildInputs = [
+    appstream
+    desktop-file-utils
+    gobject-introspection
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [ libadwaita ];
+
+  dependencies = [
+    python3Packages.pycountry
+    python3Packages.pygobject3
+    tractor
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    homepage = "https://framagit.org/tractor/carburetor";
+    description = "Graphical settings app for Tractor in GTK";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "carburetor";
+    maintainers = with lib.maintainers; [ mksafavi ];
+  };
+}
