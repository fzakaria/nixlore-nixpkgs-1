From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inxi: move to pkgs/by-name
Date: Fri, 20 Sep 2024 08:32:31 +0000
Message-ID: <343209.patch.4ad4b46c7142@nixpkgs.nixlore.dev>
In-Reply-To: <343209@nixpkgs.nixlore.dev>
References: <343209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343209/commits/4ad4b46c7142f0b24b9a6e6de4bc0f597e57ed3d
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inxi/package.nix   | 105 +++++++++++++++++++++++++++++
 pkgs/tools/system/inxi/default.nix | 105 -----------------------------
 pkgs/top-level/all-packages.nix    |   2 -
 3 files changed, 105 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/in/inxi/package.nix
 delete mode 100644 pkgs/tools/system/inxi/default.nix

diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
new file mode 100644
index 000000000000..178914964528
--- /dev/null
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  perl,
+  perlPackages,
+  makeWrapper,
+  ps,
+  dnsutils, # dig is recommended for multiple categories
+  withRecommends ? false, # Install (almost) all recommended tools (see --recommends)
+  withRecommendedSystemPrograms ? withRecommends,
+  util-linuxMinimal,
+  dmidecode,
+  file,
+  hddtemp,
+  iproute2,
+  ipmitool,
+  usbutils,
+  kmod,
+  lm_sensors,
+  smartmontools,
+  binutils,
+  tree,
+  upower,
+  pciutils,
+  withRecommendedDisplayInformationPrograms ? withRecommends,
+  mesa-demos,
+  xorg,
+}:
+
+let
+  prefixPath = programs: "--prefix PATH ':' '${lib.makeBinPath programs}'";
+  recommendedSystemPrograms = lib.optionals withRecommendedSystemPrograms [
+    util-linuxMinimal
+    dmidecode
+    file
+    hddtemp
+    iproute2
+    ipmitool
+    usbutils
+    kmod
+    lm_sensors
+    smartmontools
+    binutils
+    tree
+    upower
+    pciutils
+  ];
+  recommendedDisplayInformationPrograms = lib.optionals withRecommendedDisplayInformationPrograms (
+    [ mesa-demos ]
+    ++ (with xorg; [
+      xdpyinfo
+      xprop
+      xrandr
+    ])
+  );
+  programs =
+    # Core programs
+    [
+      ps
+      dnsutils
+    ] ++ recommendedSystemPrograms ++ recommendedDisplayInformationPrograms;
+in
+stdenv.mkDerivation rec {
+  pname = "inxi";
+  version = "3.3.35-1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "smxi";
+    repo = "inxi";
+    rev = version;
+    hash = "sha256-wWG/fs+tZIiFI+dcqfwXeh9RxT2zJDiAZoizhAAu60Q=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ perl ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp inxi $out/bin/
+    wrapProgram $out/bin/inxi \
+      --set PERL5LIB "${perlPackages.makePerlPath (with perlPackages; [ CpanelJSONXS ])}" \
+      ${prefixPath programs}
+    mkdir -p $out/share/man/man1
+    cp inxi.1 $out/share/man/man1/
+  '';
+
+  meta = with lib; {
+    description = "Full featured CLI system information tool";
+    longDescription = ''
+      inxi is a command line system information script built for console and
+      IRC. It is also used a debugging tool for forum technical support to
+      quickly ascertain users' system configurations and hardware. inxi shows
+      system hardware, CPU, drivers, Xorg, Desktop, Kernel, gcc version(s),
+      Processes, RAM usage, and a wide variety of other useful information.
+    '';
+    homepage = "https://smxi.org/docs/inxi.htm";
+    changelog = "https://github.com/smxi/inxi/blob/${version}/inxi.changelog";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = [ ];
+    mainProgram = "inxi";
+  };
+}
diff --git a/pkgs/tools/system/inxi/default.nix b/pkgs/tools/system/inxi/default.nix
deleted file mode 100644
index 178914964528..000000000000
--- a/pkgs/tools/system/inxi/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitea,
-  perl,
-  perlPackages,
-  makeWrapper,
-  ps,
-  dnsutils, # dig is recommended for multiple categories
-  withRecommends ? false, # Install (almost) all recommended tools (see --recommends)
-  withRecommendedSystemPrograms ? withRecommends,
-  util-linuxMinimal,
-  dmidecode,
-  file,
-  hddtemp,
-  iproute2,
-  ipmitool,
-  usbutils,
-  kmod,
-  lm_sensors,
-  smartmontools,
-  binutils,
-  tree,
-  upower,
-  pciutils,
-  withRecommendedDisplayInformationPrograms ? withRecommends,
-  mesa-demos,
-  xorg,
-}:
-
-let
-  prefixPath = programs: "--prefix PATH ':' '${lib.makeBinPath programs}'";
-  recommendedSystemPrograms = lib.optionals withRecommendedSystemPrograms [
-    util-linuxMinimal
-    dmidecode
-    file
-    hddtemp
-    iproute2
-    ipmitool
-    usbutils
-    kmod
-    lm_sensors
-    smartmontools
-    binutils
-    tree
-    upower
-    pciutils
-  ];
-  recommendedDisplayInformationPrograms = lib.optionals withRecommendedDisplayInformationPrograms (
-    [ mesa-demos ]
-    ++ (with xorg; [
-      xdpyinfo
-      xprop
-      xrandr
-    ])
-  );
-  programs =
-    # Core programs
-    [
-      ps
-      dnsutils
-    ] ++ recommendedSystemPrograms ++ recommendedDisplayInformationPrograms;
-in
-stdenv.mkDerivation rec {
-  pname = "inxi";
-  version = "3.3.35-1";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "smxi";
-    repo = "inxi";
-    rev = version;
-    hash = "sha256-wWG/fs+tZIiFI+dcqfwXeh9RxT2zJDiAZoizhAAu60Q=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perl ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp inxi $out/bin/
-    wrapProgram $out/bin/inxi \
-      --set PERL5LIB "${perlPackages.makePerlPath (with perlPackages; [ CpanelJSONXS ])}" \
-      ${prefixPath programs}
-    mkdir -p $out/share/man/man1
-    cp inxi.1 $out/share/man/man1/
-  '';
-
-  meta = with lib; {
-    description = "Full featured CLI system information tool";
-    longDescription = ''
-      inxi is a command line system information script built for console and
-      IRC. It is also used a debugging tool for forum technical support to
-      quickly ascertain users' system configurations and hardware. inxi shows
-      system hardware, CPU, drivers, Xorg, Desktop, Kernel, gcc version(s),
-      Processes, RAM usage, and a wide variety of other useful information.
-    '';
-    homepage = "https://smxi.org/docs/inxi.htm";
-    changelog = "https://github.com/smxi/inxi/blob/${version}/inxi.changelog";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = [ ];
-    mainProgram = "inxi";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c4d82f04ae2..39af5f44d3c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8766,8 +8766,6 @@ with pkgs;
 
   invoice2data  = callPackage ../tools/text/invoice2data  { };
 
-  inxi = callPackage ../tools/system/inxi { };
-
   iodine = callPackage ../tools/networking/iodine { };
 
   ioc-scan = callPackage ../tools/security/ioc-scan { };
