From: "Vonixxx" <vonixxxwork@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] search: init at 1.0
Date: Tue, 13 Aug 2024 11:21:24 +0000
Message-ID: <334362.patch.e43941483191@nixpkgs.nixlore.dev>
In-Reply-To: <334362@nixpkgs.nixlore.dev>
References: <334362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334362/commits/e43941483191a4bd66ceb592f6cecea96b2cddac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/search/package.nix | 63 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/se/search/package.nix

diff --git a/pkgs/by-name/se/search/package.nix b/pkgs/by-name/se/search/package.nix
new file mode 100644
index 000000000000..f439abf71b9c
--- /dev/null
+++ b/pkgs/by-name/se/search/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  odin,
+  xorg,
+  libGL,
+  stdenv,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "V1.0";
+  pname   = "search";
+
+  src = fetchFromGitHub {
+    repo  = "Search";
+    owner = "Vonixxx";
+    rev   = finalAttrs.version;
+    hash  = "sha256-VIxdF3+/3CjPw/L/e44oEDvZ8uPUpXcq8RPo4Eidn7M=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    odin
+    libGL
+    xorg.libX11
+  ];
+
+  postPatch = ''
+     patchShebangs build.sh
+  '';
+
+  buildPhase = ''
+     runHook preBuild
+
+     ./build.sh
+
+     runHook postBuild
+  '';
+
+  installPhase = ''
+     runHook preInstall
+
+     install -Dm755 search $out/bin/search
+     wrapProgram $out/bin/search --set-default ODIN_ROOT ${odin}/share
+
+     runHook postInstall
+  '';
+
+  meta = {
+    inherit (odin.meta) platforms;
+    description = "A Simple Search Utility";
+    homepage = "https://github.com/Vonixxx/Search";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      vonixxx
+    ];
+    mainProgram = "search";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a8e717d4047..8bc2d743d020 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -268,6 +268,8 @@ with pkgs;
 
   archipelago-minecraft = callPackage ../by-name/ar/archipelago/package.nix { extraPackages = [jdk17]; };
 
+  search = callPackage ../by-name/se/search/package.nix { };
+
   asciicam = callPackage ../applications/video/asciicam { };
 
   asitop = pkgs.python3Packages.callPackage ../os-specific/darwin/asitop { };
