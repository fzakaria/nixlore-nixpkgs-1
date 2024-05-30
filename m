From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] simp: init at 3.5.3
Date: Thu, 30 May 2024 07:43:48 +0000
Message-ID: <315825.patch.e8e64981fb29@nixpkgs.nixlore.dev>
In-Reply-To: <315825@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825/commits/e8e64981fb296e96b9a9da5dcbb0c11f42f8b62c
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/by-name/si/simp/package.nix | 86 ++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/si/simp/package.nix

diff --git a/pkgs/by-name/si/simp/package.nix b/pkgs/by-name/si/simp/package.nix
new file mode 100644
index 000000000000..575f5f380fc1
--- /dev/null
+++ b/pkgs/by-name/si/simp/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  libxkbcommon,
+  vulkan-loader,
+  stdenv,
+  darwin,
+  wayland,
+  cargo-about,
+  makeDesktopItem,
+  dav1d,
+  libheif,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "simp";
+  version = "3.5.3";
+
+  src = fetchFromGitHub {
+    owner = "Kl4rry";
+    repo = "simp";
+    rev = "v${version}";
+    hash = "sha256-NALVHcU+NhCT5w+pn6WhP+cFGPuDhnPt+IDNHN/oqls=";
+  };
+
+  cargoHash = "sha256-Wp50ldXGy7MLQTnvZDx3LIr8jLBpkoCrh0/xPowIn54=";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    cargo-about
+  ];
+
+  buildInputs =
+    [ stdenv.cc.cc.lib ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.AppKit
+      darwin.apple_sdk.frameworks.CoreGraphics
+      darwin.apple_sdk.frameworks.CoreServices
+      darwin.apple_sdk.frameworks.Foundation
+      darwin.apple_sdk.frameworks.Metal
+      darwin.apple_sdk.frameworks.QuartzCore
+    ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "simp";
+      desktopName = "simp";
+      genericName = "Image Editor";
+      exec = "simp %U";
+      icon = "icon";
+      categories = [ "Graphics" ];
+      mimeTypes = [ "image/bmp" ];
+    })
+  ];
+
+  preBuild = ''
+    # replace variable from git cmd output
+    sed -i '35,39c let git_hash=String::from("${version}");' build.rs
+  '';
+
+  appendRunpaths = [
+    (lib.makeLibraryPath (
+      [
+        dav1d
+        libheif
+        libxkbcommon
+        vulkan-loader
+      ]
+      ++ lib.optionals stdenv.isLinux [ wayland ]
+    ))
+  ];
+  postInstall = ''
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    cp $src/icon.png $out/share/icons/hicolor/256x256/apps/
+  '';
+
+  meta = {
+    description = "A fast and simple GPU-accelerated image manipulation program";
+    homepage = "https://github.com/Kl4rry/simp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ oluceps ];
+    mainProgram = "simp";
+  };
+}
