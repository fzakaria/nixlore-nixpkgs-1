From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gifski: move to by-name
Date: Mon, 18 Nov 2024 14:11:12 +0000
Message-ID: <356968.patch.0cf736ebdd17@nixpkgs.nixlore.dev>
In-Reply-To: <356968@nixpkgs.nixlore.dev>
References: <356968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356968/commits/0cf736ebdd17471a0ae354fa4e8d67ec7992b775
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gifski/package.nix     | 52 ++++++++++++++++++++++++++
 pkgs/tools/graphics/gifski/default.nix | 52 --------------------------
 pkgs/top-level/all-packages.nix        |  4 --
 3 files changed, 52 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/gi/gifski/package.nix
 delete mode 100644 pkgs/tools/graphics/gifski/default.nix

diff --git a/pkgs/by-name/gi/gifski/package.nix b/pkgs/by-name/gi/gifski/package.nix
new file mode 100644
index 000000000000..80c78c5992bb
--- /dev/null
+++ b/pkgs/by-name/gi/gifski/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  ffmpeg_6,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gifski";
+  version = "1.32.0";
+
+  src = fetchFromGitHub {
+    owner = "ImageOptim";
+    repo = "gifski";
+    rev = version;
+    hash = "sha256-Sl8HRc5tfRcYxXsXmvZ3M+f7PU7+1jz+IKWPhWWQ/us=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-iWH0lXHolLpNVE/pgy1cOwiTMNRVy2JrruhQ/S4tp8M=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    ffmpeg_6
+  ];
+
+  buildFeatures = [ "video" ];
+
+  # When the default checkType of release is used, we get the following error:
+  #
+  #   error: the crate `gifski` is compiled with the panic strategy `abort` which
+  #   is incompatible with this crate's strategy of `unwind`
+  #
+  # It looks like https://github.com/rust-lang/cargo/issues/6313, which does not
+  # outline a solution.
+  #
+  checkType = "debug";
+
+  meta = with lib; {
+    description = "GIF encoder based on libimagequant (pngquant)";
+    homepage = "https://gif.ski/";
+    changelog = "https://github.com/ImageOptim/gifski/releases/tag/${src.rev}";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "gifski";
+  };
+}
diff --git a/pkgs/tools/graphics/gifski/default.nix b/pkgs/tools/graphics/gifski/default.nix
deleted file mode 100644
index a51bce5453a3..000000000000
--- a/pkgs/tools/graphics/gifski/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  ffmpeg,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gifski";
-  version = "1.32.0";
-
-  src = fetchFromGitHub {
-    owner = "ImageOptim";
-    repo = "gifski";
-    rev = version;
-    hash = "sha256-Sl8HRc5tfRcYxXsXmvZ3M+f7PU7+1jz+IKWPhWWQ/us=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-iWH0lXHolLpNVE/pgy1cOwiTMNRVy2JrruhQ/S4tp8M=";
-
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    ffmpeg
-  ];
-
-  buildFeatures = [ "video" ];
-
-  # When the default checkType of release is used, we get the following error:
-  #
-  #   error: the crate `gifski` is compiled with the panic strategy `abort` which
-  #   is incompatible with this crate's strategy of `unwind`
-  #
-  # It looks like https://github.com/rust-lang/cargo/issues/6313, which does not
-  # outline a solution.
-  #
-  checkType = "debug";
-
-  meta = with lib; {
-    description = "GIF encoder based on libimagequant (pngquant)";
-    homepage = "https://gif.ski/";
-    changelog = "https://github.com/ImageOptim/gifski/releases/tag/${src.rev}";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "gifski";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6a847b642dd..f84d9334c65d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3564,10 +3564,6 @@ with pkgs;
 
   gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
 
-  gifski = callPackage ../tools/graphics/gifski {
-    ffmpeg = ffmpeg_6;
-  };
-
   gitlab = callPackage ../applications/version-management/gitlab { };
   gitlab-ee = callPackage ../applications/version-management/gitlab {
     gitlabEnterprise = true;
