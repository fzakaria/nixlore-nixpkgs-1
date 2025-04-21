From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfirePlugins.qwf-overview: init at 1.0.0
Date: Mon, 21 Apr 2025 10:45:04 +0000
Message-ID: <400509.patch.220c2938213f@nixpkgs.nixlore.dev>
In-Reply-To: <400509@nixpkgs.nixlore.dev>
References: <400509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400509/commits/220c2938213fe4466a38232cee7f3d74d48d9ea1
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/wayfire/plugins.nix       |  1 +
 .../window-managers/wayfire/qwf-overview.nix  | 63 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/window-managers/wayfire/qwf-overview.nix

diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
index 5675e53b7e33..24122b19c9af 100644
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -8,6 +8,7 @@ lib.makeScope pkgs.newScope (
   {
     firedecor = callPackage ./firedecor.nix { };
     focus-request = callPackage ./focus-request.nix { };
+    qwf-overview = callPackage ./qwf-overview.nix { };
     wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
     wayfire-shadows = callPackage ./wayfire-shadows.nix { };
     wcm = callPackage ./wcm.nix { };
diff --git a/pkgs/applications/window-managers/wayfire/qwf-overview.nix b/pkgs/applications/window-managers/wayfire/qwf-overview.nix
new file mode 100644
index 000000000000..53c2b4058074
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/qwf-overview.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitea,
+  gitUpdater,
+  meson,
+  ninja,
+  pkg-config,
+  wayfire,
+  libGL,
+  libinput,
+  libxkbcommon,
+  nlohmann_json,
+  xcbutilwm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qwf-overview";
+  version = "1.0.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "qtea";
+    repo = "qwf-overview";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nyTb91n1Qz1UKGrbp7Z/Jlv25Eu6/SLI5ooYjmW9PYM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    wayfire
+    libGL
+    libinput
+    libxkbcommon
+    nlohmann_json
+    xcbutilwm
+  ];
+
+  # Don't use git to determine version
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "run_command('version.sh', 'get-vcs').stdout().strip()" "'$version'"
+  '';
+
+  env = {
+    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";
+  };
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    homepage = "https://codeberg.org/qtea/qwf-overview";
+    description = "Wayfire overview plugin inspired by the GNOME Activity Overview";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ teatwig ];
+    inherit (wayfire.meta) platforms;
+  };
+})
