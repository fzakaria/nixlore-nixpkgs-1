From: "0x5a4" <54070204+0x5a4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixdecor: init
Date: Tue, 12 Nov 2024 08:50:57 +0000
Message-ID: <355376.patch.a2ece956e11e@nixpkgs.nixlore.dev>
In-Reply-To: <355376@nixpkgs.nixlore.dev>
References: <355376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355376/commits/a2ece956e11e93679bd70f9419a31ff2a5ba9ed7
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/wayfire/pixdecor.nix      | 60 +++++++++++++++++++
 .../window-managers/wayfire/plugins.nix       |  1 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/window-managers/wayfire/pixdecor.nix

diff --git a/pkgs/applications/window-managers/wayfire/pixdecor.nix b/pkgs/applications/window-managers/wayfire/pixdecor.nix
new file mode 100644
index 000000000000..a95db571f79b
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/pixdecor.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  meson,
+  ninja,
+  pkg-config,
+  wayfire,
+  libinput,
+  libxkbcommon,
+  libGL,
+  xcbutilwm,
+  nlohmann_json,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pixdecor";
+  version = "0-unstable-2024-08-17";
+
+  src = fetchFromGitHub {
+    owner = "soreau";
+    repo = "pixdecor";
+    rev = "18779dd970c703d3437173ee7f640aa210ec69ea";
+    hash = "sha256-3xdrGtEKFli/k1M5E4+0VJHs/eKhgw/50Y6YGWji6os=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  dontWrapGApps = true;
+
+  buildInputs = [
+    libGL
+    libinput
+    libxkbcommon
+    nlohmann_json
+    wayfire
+    xcbutilwm
+  ];
+
+  postPatch = ''
+    substituteInPlace metadata/meson.build \
+      --replace "wayfire.get_variable( pkgconfig: 'metadatadir' )" "join_paths(get_option('prefix'), 'share/wayfire/metadata')"
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/soreau/pixdecor";
+    description = "A highly configurable decorator plugin for wayfire,";
+    longDescription = "pixdecor features antialiased rounded corners with shadows and optional animated effects.";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _0x5a4 ];
+    inherit (wayfire.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
index e6663b477f71..06f282955733 100644
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -6,6 +6,7 @@ lib.makeScope pkgs.newScope (self:
   in {
     firedecor = callPackage ./firedecor.nix { };
     focus-request = callPackage ./focus-request.nix { };
+    pixdecor = callPackage ./pixdecor.nix { };
     wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
     wayfire-shadows = callPackage ./wayfire-shadows.nix { };
     wcm = callPackage ./wcm.nix { };
