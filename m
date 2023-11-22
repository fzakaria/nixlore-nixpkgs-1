From: "Dag Harju" <dagharju@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] overwitch: init at 1.0
Date: Wed, 22 Nov 2023 20:46:14 +0000
Message-ID: <269278.patch.3598ec3b65dd@nixpkgs.nixlore.dev>
In-Reply-To: <269278@nixpkgs.nixlore.dev>
References: <269278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269278/commits/3598ec3b65dd4f984d78de29bf3d1735464d9d42
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/overwitch/default.nix | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/audio/overwitch/default.nix

diff --git a/pkgs/applications/audio/overwitch/default.nix b/pkgs/applications/audio/overwitch/default.nix
new file mode 100644
index 000000000000..2a22f2c564c0
--- /dev/null
+++ b/pkgs/applications/audio/overwitch/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libtool
+, libusb
+, libjack2
+, libsamplerate
+, libsndfile
+, gettext
+, json-glib
+, gtk3
+, wrapGAppsHook
+, pkg-config
+, autoreconfHook
+, withGui ? true
+}:
+
+stdenv.mkDerivation rec {
+  pname = "overwitch";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "dagargo";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-RjzPGAXkw/TFv3kevOY6vZTGRdR9N1qO7plnzZ9X3jU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    libtool
+    libusb
+    libjack2
+    libsamplerate
+    libsndfile
+    gettext
+    json-glib
+    gtk3
+  ];
+
+  configureFlags = [
+    (lib.optionalString (!withGui) "CLI_ONLY=yes")
+  ];
+
+  postInstall = ''
+    # install udev/hwdb rules
+    mkdir -p $out/etc/udev/rules.d/
+    mkdir -p $out/etc/udev/hwdb.d/
+    cp ./udev/*.hwdb $out/etc/udev/hwdb.d/
+    cp ./udev/*.rules $out/etc/udev/rules.d/
+  '';
+
+  meta = with lib; {
+    description = "JACK client for Overbridge devices";
+    homepage = "https://github.com/dagargo/overwitch";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dag-h ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba3d419e5802..5945cce06737 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24454,6 +24454,8 @@ with pkgs;
 
   osmid = callPackage ../applications/audio/osmid { };
 
+  overwitch = callPackage ../applications/audio/overwitch { withGui = false; };
+
   osinfo-db = callPackage ../data/misc/osinfo-db { };
   osinfo-db-tools = callPackage ../tools/misc/osinfo-db-tools { };
 
