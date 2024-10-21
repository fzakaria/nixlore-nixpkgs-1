From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turnon: init at 1.6.1
Date: Mon, 21 Oct 2024 16:47:28 +0000
Message-ID: <350284.patch.33139a9c81a1@nixpkgs.nixlore.dev>
In-Reply-To: <350284@nixpkgs.nixlore.dev>
References: <350284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350284/commits/33139a9c81a1a89f3aa2ca6591f8b7083de3abd9
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turnon/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/tu/turnon/package.nix

diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
new file mode 100644
index 000000000000..72fcf0936ecb
--- /dev/null
+++ b/pkgs/by-name/tu/turnon/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cairo,
+  pango,
+  pkg-config,
+  libadwaita,
+  blueprint-compiler,
+  wrapGAppsHook4,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "turnon";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "swsnr";
+    repo = "turnon";
+    rev = "v${version}";
+    hash = "sha256-727v1jQBBueLHvk0DphMHnrgJe46gap3hp0ygUYezJ0=";
+  };
+
+  cargoHash = "sha256-mywGCIjsoShRPRNMkTmVh7597QdvBSIsI/HucYv3CzY=";
+
+  nativeBuildInputs = [
+    cairo
+    pango
+    pkg-config
+    blueprint-compiler
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  strictDeps = true;
+
+  preBuild = ''
+    blueprint-compiler format resources/**/*.blp
+  '';
+
+  meta = {
+    description = "Turn on devices in your local network";
+    homepage = "https://github.com/swsnr/turnon";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ mksafavi ];
+    mainProgram = "turnon";
+    platforms = lib.platforms.linux;
+  };
+}
