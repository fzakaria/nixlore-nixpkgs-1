From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] pantheon.pantheon-wayland: init at 1.0.0
Date: Fri, 13 Dec 2024 15:30:15 +0000
Message-ID: <364951.patch.86441073e7ae@nixpkgs.nixlore.dev>
In-Reply-To: <364951@nixpkgs.nixlore.dev>
References: <364951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364951/commits/86441073e7ae78420f27069015225141164ab495
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by x-d-p-pantheon 8.0.0.
---
 pkgs/desktops/pantheon/default.nix            |  2 +
 .../libraries/pantheon-wayland/default.nix    | 59 +++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix

diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index 9438e26ad1de..f22a11cd7d7b 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -115,6 +115,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   granite7 = callPackage ./libraries/granite/7 { };
 
+  pantheon-wayland = callPackage ./libraries/pantheon-wayland { };
+
   #### SERVICES
 
   contractor = callPackage ./services/contractor { };
diff --git a/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix b/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix
new file mode 100644
index 000000000000..e3977713aa1e
--- /dev/null
+++ b/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gobject-introspection,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  wayland-scanner,
+  glib,
+  gtk4,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pantheon-wayland";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "elementary";
+    repo = "pantheon-wayland";
+    rev = finalAttrs.version;
+    hash = "sha256-UKGgz3G960dPmcDaFwLjDy55x+mDPdQQv2Ejs7BujLg=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    vala
+    wayland-scanner
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gtk4
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Wayland integration library to the Pantheon Desktop";
+    homepage = "https://github.com/elementary/pantheon-wayland";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = lib.teams.pantheon.members;
+    platforms = lib.platforms.linux;
+  };
+})
