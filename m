From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] dwm-status: migrate to `pkgs/by-name`
Date: Sat, 12 Jul 2025 16:26:47 +0000
Message-ID: <424634.patch.2ddba3215ad4@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/2ddba3215ad468d27c1afd82737f20dd2cdc2044
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/dwm/dwm-status.nix        | 77 -------------------
 pkgs/by-name/dw/dwm-status/package.nix        | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 77 insertions(+), 79 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/dwm/dwm-status.nix
 create mode 100644 pkgs/by-name/dw/dwm-status/package.nix

diff --git a/pkgs/applications/window-managers/dwm/dwm-status.nix b/pkgs/applications/window-managers/dwm/dwm-status.nix
deleted file mode 100644
index 0da73c866772..000000000000
--- a/pkgs/applications/window-managers/dwm/dwm-status.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  dbus,
-  gdk-pixbuf,
-  libnotify,
-  makeWrapper,
-  pkg-config,
-  xorg,
-  enableAlsaUtils ? true,
-  alsa-utils,
-  coreutils,
-  enableNetwork ? true,
-  dnsutils,
-  iproute2,
-  wirelesstools,
-  nix-update-script,
-}:
-
-let
-  bins =
-    lib.optionals enableAlsaUtils [
-      alsa-utils
-      coreutils
-    ]
-    ++ lib.optionals enableNetwork [
-      dnsutils
-      iproute2
-      wirelesstools
-    ];
-in
-
-rustPlatform.buildRustPackage rec {
-  pname = "dwm-status";
-  version = "1.10.0";
-
-  src = fetchFromGitHub {
-    owner = "Gerschtli";
-    repo = pname;
-    tag = version;
-    hash = "sha256-982JFYZroskKppAOZjBWOFt624FfRjhXpYN57s/cM50=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-  ];
-  buildInputs = [
-    dbus
-    gdk-pixbuf
-    libnotify
-    xorg.libX11
-  ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-2/zzE6JzhqeBYLiRkx5ELaW150rk1bMTrpxSw/wxNes=";
-
-  postInstall = lib.optionalString (bins != [ ]) ''
-    wrapProgram $out/bin/dwm-status --prefix "PATH" : "${lib.makeBinPath bins}"
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Highly performant and configurable DWM status service";
-    homepage = "https://github.com/Gerschtli/dwm-status";
-    changelog = "https://github.com/Gerschtli/dwm-status/blob/${src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      gepbird
-      gerschtli
-    ];
-    mainProgram = "dwm-status";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/dw/dwm-status/package.nix b/pkgs/by-name/dw/dwm-status/package.nix
new file mode 100644
index 000000000000..0da73c866772
--- /dev/null
+++ b/pkgs/by-name/dw/dwm-status/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  dbus,
+  gdk-pixbuf,
+  libnotify,
+  makeWrapper,
+  pkg-config,
+  xorg,
+  enableAlsaUtils ? true,
+  alsa-utils,
+  coreutils,
+  enableNetwork ? true,
+  dnsutils,
+  iproute2,
+  wirelesstools,
+  nix-update-script,
+}:
+
+let
+  bins =
+    lib.optionals enableAlsaUtils [
+      alsa-utils
+      coreutils
+    ]
+    ++ lib.optionals enableNetwork [
+      dnsutils
+      iproute2
+      wirelesstools
+    ];
+in
+
+rustPlatform.buildRustPackage rec {
+  pname = "dwm-status";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "Gerschtli";
+    repo = pname;
+    tag = version;
+    hash = "sha256-982JFYZroskKppAOZjBWOFt624FfRjhXpYN57s/cM50=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+  buildInputs = [
+    dbus
+    gdk-pixbuf
+    libnotify
+    xorg.libX11
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-2/zzE6JzhqeBYLiRkx5ELaW150rk1bMTrpxSw/wxNes=";
+
+  postInstall = lib.optionalString (bins != [ ]) ''
+    wrapProgram $out/bin/dwm-status --prefix "PATH" : "${lib.makeBinPath bins}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Highly performant and configurable DWM status service";
+    homepage = "https://github.com/Gerschtli/dwm-status";
+    changelog = "https://github.com/Gerschtli/dwm-status/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gepbird
+      gerschtli
+    ];
+    mainProgram = "dwm-status";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1cc2650e9c0..04a3cdcf8e63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12059,8 +12059,6 @@ with pkgs;
     patches = config.dwm.patches or [ ];
   };
 
-  dwm-status = callPackage ../applications/window-managers/dwm/dwm-status.nix { };
-
   evilwm = callPackage ../applications/window-managers/evilwm {
     patches = config.evilwm.patches or [ ];
   };
