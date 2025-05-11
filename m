From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] casync: move to `pkgs/by-name`
Date: Sun, 11 May 2025 13:49:40 +0000
Message-ID: <406180.patch.37e664ed04d9@nixpkgs.nixlore.dev>
In-Reply-To: <406180@nixpkgs.nixlore.dev>
References: <406180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406180/commits/37e664ed04d9b9a83d6981f5e048535d5f10c5f2
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/casync/default.nix        | 83 -------------------
 pkgs/by-name/ca/casync/package.nix            | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 83 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/casync/default.nix
 create mode 100644 pkgs/by-name/ca/casync/package.nix

diff --git a/pkgs/applications/networking/sync/casync/default.nix b/pkgs/applications/networking/sync/casync/default.nix
deleted file mode 100644
index 3e8fa37f5d4b..000000000000
--- a/pkgs/applications/networking/sync/casync/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  sphinx,
-  acl,
-  curl,
-  fuse,
-  libselinux,
-  udev,
-  xz,
-  zstd,
-  fuseSupport ? true,
-  selinuxSupport ? true,
-  udevSupport ? true,
-  glibcLocales,
-  rsync,
-}:
-
-stdenv.mkDerivation {
-  pname = "casync";
-  version = "2-226-gbd8898e";
-
-  src = fetchFromGitHub {
-    owner = "systemd";
-    repo = "casync";
-    rev = "bd8898ed92685e12022dd33a04c87786b5262344";
-    sha256 = "04ibglizjzyd7ih13q6m7ic78n0mzw9nfmb3zd1fcm9j62qlq11i";
-  };
-
-  buildInputs =
-    [
-      acl
-      curl
-      xz
-      zstd
-    ]
-    ++ lib.optionals (fuseSupport) [ fuse ]
-    ++ lib.optionals (selinuxSupport) [ libselinux ]
-    ++ lib.optionals (udevSupport) [ udev ];
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-    sphinx
-  ];
-  nativeCheckInputs = [
-    glibcLocales
-    rsync
-  ];
-
-  postPatch = ''
-    for f in test/test-*.sh.in; do
-      patchShebangs $f
-    done
-    patchShebangs test/http-server.py
-  '';
-
-  PKG_CONFIG_UDEV_UDEVDIR = "lib/udev";
-  mesonFlags =
-    lib.optionals (!fuseSupport) [ "-Dfuse=false" ]
-    ++ lib.optionals (!udevSupport) [ "-Dudev=false" ]
-    ++ lib.optionals (!selinuxSupport) [ "-Dselinux=false" ];
-
-  doCheck = true;
-  preCheck = ''
-    export LC_ALL="en_US.utf-8"
-  '';
-
-  meta = with lib; {
-    description = "Content-Addressable Data Synchronizer";
-    mainProgram = "casync";
-    homepage = "https://github.com/systemd/casync";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ flokli ];
-  };
-}
diff --git a/pkgs/by-name/ca/casync/package.nix b/pkgs/by-name/ca/casync/package.nix
new file mode 100644
index 000000000000..3e8fa37f5d4b
--- /dev/null
+++ b/pkgs/by-name/ca/casync/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  sphinx,
+  acl,
+  curl,
+  fuse,
+  libselinux,
+  udev,
+  xz,
+  zstd,
+  fuseSupport ? true,
+  selinuxSupport ? true,
+  udevSupport ? true,
+  glibcLocales,
+  rsync,
+}:
+
+stdenv.mkDerivation {
+  pname = "casync";
+  version = "2-226-gbd8898e";
+
+  src = fetchFromGitHub {
+    owner = "systemd";
+    repo = "casync";
+    rev = "bd8898ed92685e12022dd33a04c87786b5262344";
+    sha256 = "04ibglizjzyd7ih13q6m7ic78n0mzw9nfmb3zd1fcm9j62qlq11i";
+  };
+
+  buildInputs =
+    [
+      acl
+      curl
+      xz
+      zstd
+    ]
+    ++ lib.optionals (fuseSupport) [ fuse ]
+    ++ lib.optionals (selinuxSupport) [ libselinux ]
+    ++ lib.optionals (udevSupport) [ udev ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    sphinx
+  ];
+  nativeCheckInputs = [
+    glibcLocales
+    rsync
+  ];
+
+  postPatch = ''
+    for f in test/test-*.sh.in; do
+      patchShebangs $f
+    done
+    patchShebangs test/http-server.py
+  '';
+
+  PKG_CONFIG_UDEV_UDEVDIR = "lib/udev";
+  mesonFlags =
+    lib.optionals (!fuseSupport) [ "-Dfuse=false" ]
+    ++ lib.optionals (!udevSupport) [ "-Dudev=false" ]
+    ++ lib.optionals (!selinuxSupport) [ "-Dselinux=false" ];
+
+  doCheck = true;
+  preCheck = ''
+    export LC_ALL="en_US.utf-8"
+  '';
+
+  meta = with lib; {
+    description = "Content-Addressable Data Synchronizer";
+    mainProgram = "casync";
+    homepage = "https://github.com/systemd/casync";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af08305faa5c..541cba050e1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2033,10 +2033,6 @@ with pkgs;
   capstone = callPackage ../development/libraries/capstone { };
   capstone_4 = callPackage ../development/libraries/capstone/4.nix { };
 
-  casync = callPackage ../applications/networking/sync/casync {
-    sphinx = buildPackages.python3Packages.sphinx;
-  };
-
   cataract = callPackage ../applications/misc/cataract { };
   cataract-unstable = callPackage ../applications/misc/cataract/unstable.nix { };
 
