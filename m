From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] asd
Date: Sat, 11 Jan 2025 17:31:51 +0000
Message-ID: <372991.patch.ff1764035487@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/ff176403548746e5f99e3677498ef91d2cbb36ad
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/devil-diffusion/devil-diffusion.nix | 116 ++++++++++++++++++
 .../graphics/devil-diffusion/default.nix      | 116 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 233 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/devil-diffusion/devil-diffusion.nix
 create mode 100644 pkgs/tools/graphics/devil-diffusion/default.nix

diff --git a/pkgs/development/tools/devil-diffusion/devil-diffusion.nix b/pkgs/development/tools/devil-diffusion/devil-diffusion.nix
new file mode 100644
index 000000000000..6de7bbba7a62
--- /dev/null
+++ b/pkgs/development/tools/devil-diffusion/devil-diffusion.nix
@@ -0,0 +1,116 @@
+{ buildFHSEnv, runCommand, callPackage, fetchurl, stdenv, bash, makeDesktopItem, copyDesktopItems, }:
+
+let
+    devil-diffusion = stdenv.mkDerivation rec {
+        name = "Devil-Diffusion";
+        src = fetchurl {
+        url = "https://github.com/Mephist0phel3s/Devil-Diffusion/archive/refs/tags/ef0ce16.tar.gz";
+        hash = "sha256-Fs5ZH/+TpnID8bbD/vMROFq9cbTnm3FNab7OPBUUEd0=";
+        };
+
+  unpackPhase = false;
+  sourceRoot = ".";
+  dontConfigure = true;
+  buildPhase = false;
+  dontBuild = true;
+  nativeBuildInputs = [bash copyDesktopItems];
+    installPhase = ''
+
+
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/pixmaps
+    cd Devil-Diffusion-ef0ce16
+    echo "where am i"
+    echo $PWD
+    echo "whats here?"
+    ls -al DevilUI
+
+
+    install -m755 -D DevilUI/ComfyUI-devil/devil-Comfy-CUDA.sh $out/bin
+    install -m755 -D DevilUI/ComfyUI-devil/devil-Comfy-CPU.sh $out/bin
+    install -m755 -D DevilUI/ComfyUI-devil/devil-Comfy-AMD.sh $out/bin
+
+    install -m755 -D DevilUI/stable-diffusion-webui-1.10.1/devil-automaticUI-CUDA.sh $out/bin
+    install -m755 -D DevilUI/stable-diffusion-webui-1.10.1/devil-automaticUI-CPU.sh $out/bin
+    install -m755 -D DevilUI/stable-diffusion-webui-1.10.1/devil-automaticUI-AMD.sh $out/bin
+
+
+
+
+    install -m755 -D DevilUI/devil-diffusion-icon.png $out/share/icons/hicolor/1024x1024/apps
+    install -m755 -D DevilUI/devil-diffusion-icon.png $out/share/pixmaps
+
+
+    runHook postInstall
+  '';
+devil-Comfy-AMD = makeDesktopItem rec { #### AMD
+  name = "Devil Diffusion Comfy AMD";
+  exec = "devil-Comfy-AMD.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion Comfy AMD";
+  categories = [ "Development" ];
+};
+devil-Comfy-CPU = makeDesktopItem rec { #### CPU
+
+  name = "Devil Diffusion Comfy CPU";
+  exec = "devil-Comfy-CPU.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion Comfy CPU";
+  categories = [ "Development" ];
+};
+devil-Comfy-CUDA = makeDesktopItem rec { #### CUDA
+
+
+  name = "Devil Diffusion Comfy CUDA";
+  exec = "devil-Comfy-CUDA.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion Comfy CUDA";
+  categories = [ "Development" ];
+};
+devil-automaticUI-AMD = makeDesktopItem rec { #### AMD
+
+
+
+
+
+  name = "Devil Diffusion automaticUI AMD";
+  exec = "devil-automaticUI-AMD.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion automaticUI AMD";
+  categories = [ "Development" ];
+};
+devil-automaticUI-CPU = makeDesktopItem rec { #### CPU
+
+
+  name = "Devil Diffusion automaticUI CPU";
+  exec = "devil-automaticUI-CPU.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion automaticUI CPU";
+  categories = [ "Development" ];
+};
+devil-automaticUI-CUDA = makeDesktopItem rec { #### CUDA
+
+
+  name = "Devil Diffusion automaticUI CUDA";
+  exec = "devil-automaticUI-CUDA.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion automaticUI CUDA";
+  categories = [ "Development" ];
+};};
+
+in
+
+ buildFHSEnv rec {
+    name = "Devil-Diffusion-env";
+#    runScript = "";
+
+
+    targetPkgs = pkgs: [devil-diffusion];}
diff --git a/pkgs/tools/graphics/devil-diffusion/default.nix b/pkgs/tools/graphics/devil-diffusion/default.nix
new file mode 100644
index 000000000000..6de7bbba7a62
--- /dev/null
+++ b/pkgs/tools/graphics/devil-diffusion/default.nix
@@ -0,0 +1,116 @@
+{ buildFHSEnv, runCommand, callPackage, fetchurl, stdenv, bash, makeDesktopItem, copyDesktopItems, }:
+
+let
+    devil-diffusion = stdenv.mkDerivation rec {
+        name = "Devil-Diffusion";
+        src = fetchurl {
+        url = "https://github.com/Mephist0phel3s/Devil-Diffusion/archive/refs/tags/ef0ce16.tar.gz";
+        hash = "sha256-Fs5ZH/+TpnID8bbD/vMROFq9cbTnm3FNab7OPBUUEd0=";
+        };
+
+  unpackPhase = false;
+  sourceRoot = ".";
+  dontConfigure = true;
+  buildPhase = false;
+  dontBuild = true;
+  nativeBuildInputs = [bash copyDesktopItems];
+    installPhase = ''
+
+
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/pixmaps
+    cd Devil-Diffusion-ef0ce16
+    echo "where am i"
+    echo $PWD
+    echo "whats here?"
+    ls -al DevilUI
+
+
+    install -m755 -D DevilUI/ComfyUI-devil/devil-Comfy-CUDA.sh $out/bin
+    install -m755 -D DevilUI/ComfyUI-devil/devil-Comfy-CPU.sh $out/bin
+    install -m755 -D DevilUI/ComfyUI-devil/devil-Comfy-AMD.sh $out/bin
+
+    install -m755 -D DevilUI/stable-diffusion-webui-1.10.1/devil-automaticUI-CUDA.sh $out/bin
+    install -m755 -D DevilUI/stable-diffusion-webui-1.10.1/devil-automaticUI-CPU.sh $out/bin
+    install -m755 -D DevilUI/stable-diffusion-webui-1.10.1/devil-automaticUI-AMD.sh $out/bin
+
+
+
+
+    install -m755 -D DevilUI/devil-diffusion-icon.png $out/share/icons/hicolor/1024x1024/apps
+    install -m755 -D DevilUI/devil-diffusion-icon.png $out/share/pixmaps
+
+
+    runHook postInstall
+  '';
+devil-Comfy-AMD = makeDesktopItem rec { #### AMD
+  name = "Devil Diffusion Comfy AMD";
+  exec = "devil-Comfy-AMD.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion Comfy AMD";
+  categories = [ "Development" ];
+};
+devil-Comfy-CPU = makeDesktopItem rec { #### CPU
+
+  name = "Devil Diffusion Comfy CPU";
+  exec = "devil-Comfy-CPU.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion Comfy CPU";
+  categories = [ "Development" ];
+};
+devil-Comfy-CUDA = makeDesktopItem rec { #### CUDA
+
+
+  name = "Devil Diffusion Comfy CUDA";
+  exec = "devil-Comfy-CUDA.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion Comfy CUDA";
+  categories = [ "Development" ];
+};
+devil-automaticUI-AMD = makeDesktopItem rec { #### AMD
+
+
+
+
+
+  name = "Devil Diffusion automaticUI AMD";
+  exec = "devil-automaticUI-AMD.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion automaticUI AMD";
+  categories = [ "Development" ];
+};
+devil-automaticUI-CPU = makeDesktopItem rec { #### CPU
+
+
+  name = "Devil Diffusion automaticUI CPU";
+  exec = "devil-automaticUI-CPU.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion automaticUI CPU";
+  categories = [ "Development" ];
+};
+devil-automaticUI-CUDA = makeDesktopItem rec { #### CUDA
+
+
+  name = "Devil Diffusion automaticUI CUDA";
+  exec = "devil-automaticUI-CUDA.sh";
+  icon = "devil-diffusion-icon.ico";
+  terminal = true;
+  desktopName = "Devil Diffusion automaticUI CUDA";
+  categories = [ "Development" ];
+};};
+
+in
+
+ buildFHSEnv rec {
+    name = "Devil-Diffusion-env";
+#    runScript = "";
+
+
+    targetPkgs = pkgs: [devil-diffusion];}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f0541455da9..0d7d0d91916d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -327,7 +327,7 @@ with pkgs;
 
   djhtml = python3Packages.callPackage ../development/tools/djhtml { };
 
-  devil-diffusion = callPackage ../development/tools/devil-diffusion { };
+  devil-diffusion = callPackage ../tools/graphics/devil-diffusion/ { };
 
   dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
 
