From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waycorner: move to by-name overlay; format via nixfmt
Date: Sun, 22 Sep 2024 06:17:38 +0000
Message-ID: <343652.patch.c4045a54b42d@nixpkgs.nixlore.dev>
In-Reply-To: <343652@nixpkgs.nixlore.dev>
References: <343652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343652/commits/c4045a54b42d02e16dd3f1f6761a13b920dcd2f0
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waycorner/default.nix | 41 --------------------
 pkgs/by-name/wa/waycorner/package.nix        | 41 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/waycorner/default.nix
 create mode 100644 pkgs/by-name/wa/waycorner/package.nix

diff --git a/pkgs/applications/misc/waycorner/default.nix b/pkgs/applications/misc/waycorner/default.nix
deleted file mode 100644
index 2d1303bb26c7..000000000000
--- a/pkgs/applications/misc/waycorner/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, makeWrapper
-, rustPlatform
-, pkg-config
-, fetchFromGitHub
-, wayland
-,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "waycorner";
-  version = "0.2.3";
-  src = fetchFromGitHub {
-    owner = "AndreasBackx";
-    repo = "waycorner";
-    rev = version;
-    hash = "sha256-b8juIhJ3kh+NJc8RUVVoatqjWISSW0ir/vk2Dz/428Y=";
-  };
-  cargoHash = "sha256-LGxFRGzQ8jOfxT5di3+YGqfS5KM4+Br6KlTFpPbkJyU=";
-  buildInputs = [
-    wayland
-  ];
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-  postFixup = ''
-    # the program looks for libwayland-client.so at runtime
-    wrapProgram $out/bin/waycorner \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]}
-  '';
-
-  meta = with lib; {
-    description = "Hot corners for Wayland";
-    mainProgram = "waycorner";
-    changelog = "https://github.com/AndreasBackx/waycorner/blob/main/CHANGELOG.md";
-    homepage = "https://github.com/AndreasBackx/waycorner";
-    platforms = platforms.linux;
-    license = licenses.mit;
-    maintainers = with maintainers; [ NotAShelf ];
-  };
-}
diff --git a/pkgs/by-name/wa/waycorner/package.nix b/pkgs/by-name/wa/waycorner/package.nix
new file mode 100644
index 000000000000..0c850dfa4cfa
--- /dev/null
+++ b/pkgs/by-name/wa/waycorner/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  makeWrapper,
+  rustPlatform,
+  pkg-config,
+  fetchFromGitHub,
+  wayland,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "waycorner";
+  version = "0.2.3";
+  src = fetchFromGitHub {
+    owner = "AndreasBackx";
+    repo = "waycorner";
+    rev = version;
+    hash = "sha256-b8juIhJ3kh+NJc8RUVVoatqjWISSW0ir/vk2Dz/428Y=";
+  };
+  cargoHash = "sha256-LGxFRGzQ8jOfxT5di3+YGqfS5KM4+Br6KlTFpPbkJyU=";
+  buildInputs = [
+    wayland
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  postFixup = ''
+    # the program looks for libwayland-client.so at runtime
+    wrapProgram $out/bin/waycorner \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]}
+  '';
+
+  meta = with lib; {
+    description = "Hot corners for Wayland";
+    mainProgram = "waycorner";
+    changelog = "https://github.com/AndreasBackx/waycorner/blob/main/CHANGELOG.md";
+    homepage = "https://github.com/AndreasBackx/waycorner";
+    platforms = platforms.linux;
+    license = licenses.mit;
+    maintainers = with maintainers; [ NotAShelf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d90dcf21119..0484cff1219c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30375,8 +30375,6 @@ with pkgs;
 
   remontoire = callPackage ../applications/misc/remontoire { };
 
-  waycorner = callPackage ../applications/misc/waycorner { };
-
   wayshot = callPackage ../tools/misc/wayshot { };
 
   waylevel = callPackage ../tools/misc/waylevel { };
