From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: fix renamed incus container tests
Date: Sat, 30 Mar 2024 02:43:57 +0000
Message-ID: <300151.patch.248dc21a54b8@nixpkgs.nixlore.dev>
In-Reply-To: <300151@nixpkgs.nixlore.dev>
References: <300151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300151/commits/248dc21a54b85fd3c613252416eb309719569c2f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxcfs/package.nix             | 82 +++++++++++++++++++
 pkgs/os-specific/linux/lxc/default.nix        |  4 +-
 pkgs/os-specific/linux/lxcfs/default.nix      | 77 -----------------
 .../virtualization/distrobuilder/default.nix  |  4 +-
 4 files changed, 86 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxcfs/package.nix
 delete mode 100644 pkgs/os-specific/linux/lxcfs/default.nix

diff --git a/pkgs/by-name/lx/lxcfs/package.nix b/pkgs/by-name/lx/lxcfs/package.nix
new file mode 100644
index 000000000000..07dec2a8dc8f
--- /dev/null
+++ b/pkgs/by-name/lx/lxcfs/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fuse3,
+  help2man,
+  makeWrapper,
+  meson,
+  ninja,
+  nixosTests,
+  pkg-config,
+  python3,
+  util-linux,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lxcfs";
+  version = "5.0.4";
+
+  src = fetchFromGitHub {
+    owner = "lxc";
+    repo = "lxcfs";
+    rev = "lxcfs-${version}";
+    sha256 = "sha256-vusxbFV7cnQVBOOo7E+fSyaE63f5QiE2xZhYavc8jJU=";
+  };
+
+  patches = [
+    # skip RPM spec generation
+    ./no-spec.patch
+
+    # skip installing systemd files
+    ./skip-init.patch
+
+    # fix pidfd checks and include
+    ./pidfd.patch
+  ];
+
+
+  nativeBuildInputs = [
+    meson
+    help2man
+    makeWrapper
+    ninja
+    (python3.withPackages (p: [ p.jinja2 ]))
+    pkg-config
+  ];
+  buildInputs = [ fuse3 ];
+
+  preConfigure = ''
+    patchShebangs tools/
+  '';
+
+  postInstall = ''
+    # `mount` hook requires access to the `mount` command from `util-linux`:
+    wrapProgram "$out/share/lxcfs/lxc.mount.hook" --prefix PATH : "${util-linux}/bin"
+  '';
+
+  postFixup = ''
+    # liblxcfs.so is reloaded with dlopen()
+    patchelf --set-rpath "$(patchelf --print-rpath "$out/bin/lxcfs"):$out/lib" "$out/bin/lxcfs"
+  '';
+
+  passthru.tests = {
+    incus-container-old-init = nixosTests.incus.container-old-init;
+    incus-container-new-init = nixosTests.incus.container-new-init;
+  passthru = {
+    tests = {
+      incus-container-legacy-init = nixosTests.incus.container-legacy-init;
+      incus-container-systemd-init = nixosTests.incus.container-systemd-init;
+    };
+  };
+
+  meta = {
+    description = "FUSE filesystem for LXC";
+    mainProgram = "lxcfs";
+    homepage = "https://linuxcontainers.org/lxcfs";
+    changelog = "https://linuxcontainers.org/lxcfs/news/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.lxc.members;
+  };
+}
diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
index 4026784f92a4..e525c9c3f5f7 100644
--- a/pkgs/os-specific/linux/lxc/default.nix
+++ b/pkgs/os-specific/linux/lxc/default.nix
@@ -63,8 +63,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     tests = {
-      incus-old-init = nixosTests.incus.container-old-init;
-      incus-new-init = nixosTests.incus.container-new-init;
+      incus-legacy-init = nixosTests.incus.container-legacy-init;
+      incus-systemd-init = nixosTests.incus.container-systemd-init;
     };
     updateScript = nix-update-script {
       extraArgs = [
diff --git a/pkgs/os-specific/linux/lxcfs/default.nix b/pkgs/os-specific/linux/lxcfs/default.nix
deleted file mode 100644
index 00c7f6f5edbd..000000000000
--- a/pkgs/os-specific/linux/lxcfs/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fuse3,
-  help2man,
-  makeWrapper,
-  meson,
-  ninja,
-  nixosTests,
-  pkg-config,
-  python3,
-  util-linux,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lxcfs";
-  version = "5.0.4";
-
-  src = fetchFromGitHub {
-    owner = "lxc";
-    repo = "lxcfs";
-    rev = "lxcfs-${version}";
-    sha256 = "sha256-vusxbFV7cnQVBOOo7E+fSyaE63f5QiE2xZhYavc8jJU=";
-  };
-
-  patches = [
-    # skip RPM spec generation
-    ./no-spec.patch
-
-    # skip installing systemd files
-    ./skip-init.patch
-
-    # fix pidfd checks and include
-    ./pidfd.patch
-  ];
-
-
-  nativeBuildInputs = [
-    meson
-    help2man
-    makeWrapper
-    ninja
-    (python3.withPackages (p: [ p.jinja2 ]))
-    pkg-config
-  ];
-  buildInputs = [ fuse3 ];
-
-  preConfigure = ''
-    patchShebangs tools/
-  '';
-
-  postInstall = ''
-    # `mount` hook requires access to the `mount` command from `util-linux`:
-    wrapProgram "$out/share/lxcfs/lxc.mount.hook" --prefix PATH : "${util-linux}/bin"
-  '';
-
-  postFixup = ''
-    # liblxcfs.so is reloaded with dlopen()
-    patchelf --set-rpath "$(patchelf --print-rpath "$out/bin/lxcfs"):$out/lib" "$out/bin/lxcfs"
-  '';
-
-  passthru.tests = {
-    incus-container-old-init = nixosTests.incus.container-old-init;
-    incus-container-new-init = nixosTests.incus.container-new-init;
-  };
-
-  meta = {
-    description = "FUSE filesystem for LXC";
-    mainProgram = "lxcfs";
-    homepage = "https://linuxcontainers.org/lxcfs";
-    changelog = "https://linuxcontainers.org/lxcfs/news/";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.lxc.members;
-  };
-}
diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
index fb08c7110039..5ccf8070c3c9 100644
--- a/pkgs/tools/virtualization/distrobuilder/default.nix
+++ b/pkgs/tools/virtualization/distrobuilder/default.nix
@@ -52,8 +52,8 @@ buildGoModule rec {
 
   passthru = {
     tests = {
-      incus-old-init = nixosTests.incus.container-old-init;
-      incus-new-init = nixosTests.incus.container-new-init;
+      incus-legacy-init = nixosTests.incus.container-legacy-init;
+      incus-systemd-init = nixosTests.incus.container-systemd-init;
     };
 
     generator = callPackage ./generator.nix { inherit src version; };
