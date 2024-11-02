From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlauncher: init at 0.1.2
Date: Sat, 02 Nov 2024 16:20:33 +0000
Message-ID: <353162.patch.bd112af16a93@nixpkgs.nixlore.dev>
In-Reply-To: <353162@nixpkgs.nixlore.dev>
References: <353162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353162/commits/bd112af16a933ac573b2e97eb1932e6769a13511
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlauncher/package.nix | 45 ++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprlauncher/package.nix

diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
new file mode 100644
index 000000000000..6f81ac39dd0c
--- /dev/null
+++ b/pkgs/by-name/hy/hyprlauncher/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  glib,
+  pango,
+  gtk4,
+  wrapGAppsHook4,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hyprlauncher";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "hyprutils";
+    repo = "hyprlauncher";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-SxsCfEHrJpFSi2BEFFqmJLGJIVzkluDU6ogKkTRT9e8=";
+  };
+
+  cargoHash = "sha256-MENreS+DXdJIurWUqHbeb0cCJlRnjjW1bmGdg0QoxlQ=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+  buildInputs = [
+    glib
+    pango
+    gtk4
+  ];
+
+  meta = {
+    description = "GUI for launching applications, written in Rust";
+    homepage = "https://github.com/hyprutils/hyprlauncher";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ arminius-smh ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprlauncher";
+  };
+}
