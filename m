From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/93] gnome-nettool: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:47 +0000
Message-ID: <333917.patch.80ebfdbdd38a@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/80ebfdbdd38a74f25031f18d6be18f39b60c040e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-nettool/package.nix     | 87 ++++++++++++++++++
 .../gnome/apps/gnome-nettool/default.nix      | 90 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 3 files changed, 88 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-nettool/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-nettool/default.nix

diff --git a/pkgs/by-name/gn/gnome-nettool/package.nix b/pkgs/by-name/gn/gnome-nettool/package.nix
new file mode 100644
index 000000000000..781851e18c89
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-nettool/package.nix
@@ -0,0 +1,87 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchpatch,
+  desktop-file-utils,
+  itstool,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libgtop,
+  dnsutils,
+  iputils,
+  nmap,
+  inetutils,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-nettool";
+  version = "42.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-nettool/${lib.versions.major version}/gnome-nettool-${version}.tar.xz";
+    sha256 = "pU8p7vIDiu5pVRyLGcpPdY5eueIJCkvGtWM9/wGIdR8=";
+  };
+
+  patches = [
+    # Fix build with meson 0.61
+    # https://gitlab.gnome.org/GNOME/gnome-nettool/-/merge_requests/3
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-nettool/-/commit/1124c3e1fdb8472d30b7636500229aa16cdc1244.patch";
+      sha256 = "fbpfL8Xb1GsadpQzAdmu8FSPs++bsGCVdcwnzQWttGY=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    itstool
+    meson
+    ninja
+    pkg-config
+    python3
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libgtop
+  ];
+
+  postPatch = ''
+    chmod +x postinstall.py
+    patchShebangs postinstall.py
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${
+        lib.makeBinPath [
+          dnsutils # for dig
+          iputils # for ping
+          nmap # for nmap
+          inetutils # for ping6, traceroute, whois
+        ]
+      }"
+    )
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-nettool"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-nettool";
+    description = "Collection of networking tools";
+    mainProgram = "gnome-nettool";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-nettool/default.nix b/pkgs/desktops/gnome/apps/gnome-nettool/default.nix
deleted file mode 100644
index 54cb937c4bbf..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-nettool/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  desktop-file-utils,
-  itstool,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libgtop,
-  dnsutils,
-  iputils,
-  nmap,
-  inetutils,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-nettool";
-  version = "42.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-nettool/${lib.versions.major version}/gnome-nettool-${version}.tar.xz";
-    sha256 = "pU8p7vIDiu5pVRyLGcpPdY5eueIJCkvGtWM9/wGIdR8=";
-  };
-
-  patches = [
-    # Fix build with meson 0.61
-    # https://gitlab.gnome.org/GNOME/gnome-nettool/-/merge_requests/3
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-nettool/-/commit/1124c3e1fdb8472d30b7636500229aa16cdc1244.patch";
-      sha256 = "fbpfL8Xb1GsadpQzAdmu8FSPs++bsGCVdcwnzQWttGY=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    itstool
-    meson
-    ninja
-    pkg-config
-    python3
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libgtop
-  ];
-
-  postPatch = ''
-    chmod +x postinstall.py
-    patchShebangs postinstall.py
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${
-        lib.makeBinPath [
-          dnsutils # for dig
-          iputils # for ping
-          nmap # for nmap
-          inetutils # for ping6, traceroute, whois
-        ]
-      }"
-    )
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-nettool";
-      attrPath = "gnome.gnome-nettool";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-nettool";
-    description = "Collection of networking tools";
-    mainProgram = "gnome-nettool";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 20863877d3d4..d9b983e4fbe5 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-nettool = callPackage ./apps/gnome-nettool { };
-
   gnome-notes = callPackage ./apps/gnome-notes { };
 
   gnome-power-manager = callPackage ./apps/gnome-power-manager { };
@@ -193,6 +191,7 @@ in
   gnome-logs = lib.warn "The ‘gnome.gnome-logs’ was moved to top-level. Please use ‘pkgs.gnome-logs’ directly." pkgs.gnome-logs; # Added on 2024-08-11.
   gnome-maps = lib.warn "The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly." pkgs.gnome-maps; # Added on 2024-08-11.
   gnome-music = lib.warn "The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly." pkgs.gnome-music; # Added on 2024-08-11.
+  gnome-nettool = lib.warn "The ‘gnome.gnome-nettool’ was moved to top-level. Please use ‘pkgs.gnome-nettool’ directly." pkgs.gnome-nettool; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
