From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] xdg-desktop-portal-cosmic: refactor
Date: Sat, 01 Mar 2025 20:18:19 +0000
Message-ID: <386198.patch.e3ff7d22f68a@nixpkgs.nixlore.dev>
In-Reply-To: <386198@nixpkgs.nixlore.dev>
References: <386198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386198/commits/e3ff7d22f68a085855654b8db0a2f3f4c21e8c63
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-session/package.nix    |  2 +-
 .../xd/xdg-desktop-portal-cosmic/package.nix  | 32 +++++++++++--------
 2 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index 2e802f8508e2..389ca1560a9b 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
     (placeholder "out")
   ];
 
-  env.XDP_COSMIC = lib.getExe xdg-desktop-portal-cosmic;
+  env.XDP_COSMIC = "${xdg-desktop-portal-cosmic}/libexec/xdg-desktop-portal-cosmic";
 
   passthru.providedSessions = [ "cosmic" ];
 
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 286cc25bac9c..9405db40d097 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   libcosmicAppHook,
   pkg-config,
+  util-linux,
   libgbm,
   pipewire,
   gst_all_1,
@@ -16,12 +18,14 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "xdg-desktop-portal-cosmic";
-    rev = "epoch-${version}";
+    tag = "epoch-${version}";
     hash = "sha256-wff805IIXrXC/kn5l4HrYenxNRTGDYHPmT7qTTtBi/c=";
   };
 
-  env.VERGEN_GIT_COMMIT_DATE = "2025-01-14";
-  env.VERGEN_GIT_SHA = src.rev;
+  env = {
+    VERGEN_GIT_COMMIT_DATE = "2025-01-14";
+    VERGEN_GIT_SHA = src.rev;
+  };
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-Dwlow5nUl7qHLfu4Acic2CRCJViylpPLyLBVtBgWd9A=";
@@ -32,6 +36,7 @@ rustPlatform.buildRustPackage rec {
     libcosmicAppHook
     rustPlatform.bindgenHook
     pkg-config
+    util-linux
   ];
 
   buildInputs = [
@@ -41,20 +46,19 @@ rustPlatform.buildRustPackage rec {
 
   checkInputs = [ gst_all_1.gstreamer ];
 
-  postInstall = ''
-    mkdir -p $out/share/{dbus-1/services,icons,xdg-desktop-portal/portals}
-    cp -r data/icons $out/share/icons/hicolor
-    cp data/*.service $out/share/dbus-1/services/
-    cp data/cosmic-portals.conf $out/share/xdg-desktop-portal/
-    cp data/cosmic.portal $out/share/xdg-desktop-portal/portals/
-  '';
+  dontCargoInstall = true;
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pop-os/xdg-desktop-portal-cosmic";
     description = "XDG Desktop Portal for the COSMIC Desktop Environment";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ nyabinary ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nyabinary ];
     mainProgram = "xdg-desktop-portal-cosmic";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
