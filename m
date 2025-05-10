From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typewriter: init at 0.1.0
Date: Sat, 10 May 2025 02:30:41 +0000
Message-ID: <405758.patch.c94628188392@nixpkgs.nixlore.dev>
In-Reply-To: <405758@nixpkgs.nixlore.dev>
References: <405758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405758/commits/c946281883928d3cc2ee0bd357e5afada0fc2860
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typewriter/package.nix | 68 ++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ty/typewriter/package.nix

diff --git a/pkgs/by-name/ty/typewriter/package.nix b/pkgs/by-name/ty/typewriter/package.nix
new file mode 100644
index 000000000000..f45935c8b31f
--- /dev/null
+++ b/pkgs/by-name/ty/typewriter/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  meson,
+  ninja,
+  pkg-config,
+  rustc,
+  cargo,
+  wrapGAppsHook4,
+  blueprint-compiler,
+  desktop-file-utils,
+  appstream-glib,
+  openssl,
+  libadwaita,
+  libpanel,
+  gtksourceview5,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "typewriter";
+  version = "0.1.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "JanGernert";
+    repo = "typewriter";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-c4wh59RNYMyK1rwoxzjhDCtnGnAxGABAu5cugV3P0zU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-YvzVpSAPORxjvbGQqRK1V8DKcF12NUOGOgmegJSODQc=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+    wrapGAppsHook4
+    blueprint-compiler
+    desktop-file-utils
+    appstream-glib
+  ];
+
+  buildInputs = [
+    openssl
+    libadwaita
+    libpanel
+    gtksourceview5
+  ];
+
+  meta = {
+    mainProgram = "typewriter";
+    description = "Create documents with typst";
+    homepage = "https://gitlab.gnome.org/JanGernert/typewriter";
+    changelog = "https://gitlab.gnome.org/JanGernert/typewriter/-/releases/v.${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.awwpotato ];
+  };
+})
