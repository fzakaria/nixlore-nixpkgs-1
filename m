From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] slurp: migrate to by-name
Date: Tue, 21 May 2024 01:46:22 +0000
Message-ID: <313274.patch.b809ad0cc35a@nixpkgs.nixlore.dev>
In-Reply-To: <313274@nixpkgs.nixlore.dev>
References: <313274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313274/commits/b809ad0cc35aeb2ea5a949322e6659b768540258
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurp/package.nix    | 58 ++++++++++++++++++++++++++++
 pkgs/tools/wayland/slurp/default.nix | 58 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/sl/slurp/package.nix
 delete mode 100644 pkgs/tools/wayland/slurp/default.nix

diff --git a/pkgs/by-name/sl/slurp/package.nix b/pkgs/by-name/sl/slurp/package.nix
new file mode 100644
index 000000000000..e8be0deae6c2
--- /dev/null
+++ b/pkgs/by-name/sl/slurp/package.nix
@@ -0,0 +1,58 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cairo
+, libxkbcommon
+, meson
+, ninja
+, pkg-config
+, scdoc
+, wayland
+, wayland-protocols
+, wayland-scanner
+, buildDocs ? true
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "slurp";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "emersion";
+    repo = "slurp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-2M8f3kN6tihwKlUCp2Qowv5xD6Ufb71AURXqwQShlXI=";
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ] ++ lib.optional buildDocs scdoc;
+
+  buildInputs = [
+    cairo
+    libxkbcommon
+    wayland
+    wayland-protocols
+  ];
+
+  strictDeps = true;
+
+  mesonFlags = [ (lib.mesonEnable "man-pages" buildDocs) ];
+
+  meta = with lib; {
+    changelog = "https://github.com/emersion/slurp/releases/tag/v${finalAttrs.version}";
+    description = "Select a region in a Wayland compositor";
+    inherit (wayland.meta) platforms;
+    homepage = "https://github.com/emersion/slurp";
+    license = licenses.mit;
+    mainProgram = "slurp";
+    maintainers = with maintainers; [ buffet nickcao ];
+  };
+})
diff --git a/pkgs/tools/wayland/slurp/default.nix b/pkgs/tools/wayland/slurp/default.nix
deleted file mode 100644
index e8be0deae6c2..000000000000
--- a/pkgs/tools/wayland/slurp/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cairo
-, libxkbcommon
-, meson
-, ninja
-, pkg-config
-, scdoc
-, wayland
-, wayland-protocols
-, wayland-scanner
-, buildDocs ? true
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "slurp";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "emersion";
-    repo = "slurp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-2M8f3kN6tihwKlUCp2Qowv5xD6Ufb71AURXqwQShlXI=";
-  };
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-  ] ++ lib.optional buildDocs scdoc;
-
-  buildInputs = [
-    cairo
-    libxkbcommon
-    wayland
-    wayland-protocols
-  ];
-
-  strictDeps = true;
-
-  mesonFlags = [ (lib.mesonEnable "man-pages" buildDocs) ];
-
-  meta = with lib; {
-    changelog = "https://github.com/emersion/slurp/releases/tag/v${finalAttrs.version}";
-    description = "Select a region in a Wayland compositor";
-    inherit (wayland.meta) platforms;
-    homepage = "https://github.com/emersion/slurp";
-    license = licenses.mit;
-    mainProgram = "slurp";
-    maintainers = with maintainers; [ buffet nickcao ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce162c99e57e..79af2e3512d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4683,8 +4683,6 @@ with pkgs;
 
   shotman = callPackage ../tools/wayland/shotman { };
 
-  slurp = callPackage ../tools/wayland/slurp { };
-
   sway-unwrapped = callPackage ../by-name/sw/sway-unwrapped/package.nix {
     wlroots = wlroots_0_17;
   };
