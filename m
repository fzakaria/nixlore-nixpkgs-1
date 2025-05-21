From: "sund3RRR" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] collision: 3.9.0 -> 3.10.0
Date: Wed, 21 May 2025 16:46:59 +0000
Message-ID: <409481.patch.421d71410816@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/421d7141081627323e78f19b21e92df630bc0ea0
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03b7b645e85e2fa6f196894ffdf1639113e4d378)
---
 pkgs/applications/misc/collision/default.nix | 114 ------------------
 pkgs/applications/misc/collision/shards.nix  |  42 -------
 pkgs/by-name/co/collision/package.nix        | 117 +++++++++++++++++++
 pkgs/by-name/co/collision/shards.nix         |  42 +++++++
 pkgs/top-level/all-packages.nix              |   2 -
 5 files changed, 159 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/applications/misc/collision/default.nix
 delete mode 100644 pkgs/applications/misc/collision/shards.nix
 create mode 100644 pkgs/by-name/co/collision/package.nix
 create mode 100644 pkgs/by-name/co/collision/shards.nix

diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
deleted file mode 100644
index 5211a21a9c45..000000000000
--- a/pkgs/applications/misc/collision/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  crystal,
-  wrapGAppsHook4,
-  desktopToDarwinBundle,
-  gobject-introspection,
-  nautilus-python,
-  python3,
-  libadwaita,
-  openssl,
-  libxml2,
-  pkg-config,
-  gitUpdater,
-  _experimental-update-script-combinators,
-  runCommand,
-  crystal2nix,
-  writeShellScript,
-}:
-
-crystal.buildCrystalPackage rec {
-  pname = "Collision";
-  version = "3.9.0";
-
-  src = fetchFromGitHub {
-    owner = "GeopJr";
-    repo = "Collision";
-    rev = "v${version}";
-    hash = "sha256-c/74LzDM63w5zW8z2T8o4Efvuzj791/zTSKEDN32uak=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail 'gtk-update-icon-cache $(PREFIX)/share/icons/hicolor' 'true'
-  '';
-
-  shardsFile = ./shards.nix;
-  copyShardDeps = true;
-
-  preBuild = ''
-    cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug
-    cd ../.. && mkdir bin/ && cp lib/gi-crystal/bin/gi-crystal bin/
-  '';
-
-  # Crystal compiler has a strange issue with OpenSSL. The project will not compile due to
-  # main_module:(.text+0x6f0): undefined reference to `SSL_library_init'
-  # There is an explanation for this https://danilafe.com/blog/crystal_nix_revisited/
-  # Shortly, adding pkg-config to buildInputs along with openssl fixes the issue.
-
-  nativeBuildInputs = [
-    wrapGAppsHook4
-    pkg-config
-    gobject-introspection
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
-
-  buildInputs = [
-    libadwaita
-    openssl
-    libxml2
-    nautilus-python
-    python3.pkgs.pygobject3
-  ];
-
-  buildTargets = [
-    "bindings"
-    "build"
-  ];
-
-  doCheck = false;
-  doInstallCheck = false;
-
-  installTargets = [
-    "desktop"
-    "install"
-  ];
-
-  postInstall = ''
-    install -Dm555 ./nautilus-extension/collision-extension.py -t $out/share/nautilus-python/extensions
-  '';
-
-  passthru = {
-    updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { rev-prefix = "v"; })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "collision.shardLock" ./shard.lock)
-      {
-        command = [
-          (writeShellScript "update-lock" "cd $1; ${lib.getExe crystal2nix}")
-          ./.
-        ];
-        supportedFeatures = [ "silent" ];
-      }
-      {
-        command = [
-          "rm"
-          ./shard.lock
-        ];
-        supportedFeatures = [ "silent" ];
-      }
-    ];
-    shardLock = runCommand "shard.lock" { inherit src; } ''
-      cp $src/shard.lock $out
-    '';
-  };
-
-  meta = with lib; {
-    description = "Check hashes for your files";
-    homepage = "https://github.com/GeopJr/Collision";
-    license = licenses.bsd2;
-    mainProgram = "collision";
-    maintainers = with maintainers; [ sund3RRR ];
-    teams = [ teams.gnome-circle ];
-  };
-}
diff --git a/pkgs/applications/misc/collision/shards.nix b/pkgs/applications/misc/collision/shards.nix
deleted file mode 100644
index 92de6b8655b2..000000000000
--- a/pkgs/applications/misc/collision/shards.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  blake3 = {
-    url = "https://github.com/geopjr/blake3.cr.git";
-    rev = "v1.3.0";
-    sha256 = "0pc3h7b5gfkmxlw708qaqjfzjvv5ig3iwxxainq6pwfhpff4a5wd";
-  };
-  gettext = {
-    url = "https://github.com/geopjr/gettext.cr.git";
-    rev = "v1.0.0";
-    sha256 = "1y27m4170rr4532j56grzhwbz8hj6z7j3zfkd0jnfwnsxclks1kc";
-  };
-  gi-crystal = {
-    url = "https://github.com/hugopl/gi-crystal.git";
-    rev = "v0.24.0";
-    sha256 = "0x356xn35008l573qhyl1sdddc9cc5i3bsa4c7865kgq9521ifyh";
-  };
-  gtk4 = {
-    url = "https://github.com/hugopl/gtk4.cr.git";
-    rev = "v0.17.0";
-    sha256 = "0lv3nvsanxi4g2322zvkf1jxx5zgzaapk228vcw2cl0ja1drm06d";
-  };
-  harfbuzz = {
-    url = "https://github.com/hugopl/harfbuzz.cr.git";
-    rev = "v0.2.0";
-    sha256 = "06wgqxwyib5416yp53j2iwcbr3bl4jjxb1flm7z103l365par694";
-  };
-  libadwaita = {
-    url = "https://github.com/geopjr/libadwaita.cr.git";
-    rev = "cffabb56e911d2a90c53c2fd14d6bd08bf5ac446";
-    sha256 = "0gcq04vgxg0vff9fcalgzq9phq0y76diihkzhlfn91bdxwkx7rl3";
-  };
-  non-blocking-spawn = {
-    url = "https://github.com/geopjr/non-blocking-spawn.git";
-    rev = "v1.1.0";
-    sha256 = "1h43gskannylaai4dz2sjb6rds2h6slm1krg88inan12silhp66c";
-  };
-  pango = {
-    url = "https://github.com/hugopl/pango.cr.git";
-    rev = "v0.3.1";
-    sha256 = "0xlf127flimnll875mcq92q7xsi975rrgdpcpmnrwllhdhfx9qmv";
-  };
-}
diff --git a/pkgs/by-name/co/collision/package.nix b/pkgs/by-name/co/collision/package.nix
new file mode 100644
index 000000000000..eb2552c1e097
--- /dev/null
+++ b/pkgs/by-name/co/collision/package.nix
@@ -0,0 +1,117 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  crystal,
+  wrapGAppsHook4,
+  desktopToDarwinBundle,
+  gobject-introspection,
+  nautilus-python,
+  python3,
+  libadwaita,
+  openssl,
+  libxml2,
+  pkg-config,
+  gitUpdater,
+  _experimental-update-script-combinators,
+  runCommand,
+  crystal2nix,
+  writeShellScript,
+}:
+
+crystal.buildCrystalPackage rec {
+  pname = "Collision";
+  version = "3.10.0";
+
+  src = fetchFromGitHub {
+    owner = "GeopJr";
+    repo = "Collision";
+    rev = "v${version}";
+    hash = "sha256-ZXGhMicwlkXUw8I6HUNVxY4vCaVixdV76+wYn34Py6Q=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'gtk-update-icon-cache $(PREFIX)/share/icons/hicolor' 'true'
+  '';
+
+  shardsFile = ./shards.nix;
+  copyShardDeps = true;
+
+  preBuild = ''
+    cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug && \
+    install -Dm755 bin/gi-crystal ../../bin/gi-crystal && cd ../..
+  '';
+
+  # Crystal compiler has a strange issue with OpenSSL. The project will not compile due to
+  # main_module:(.text+0x6f0): undefined reference to `SSL_library_init'
+  # There is an explanation for this https://danilafe.com/blog/crystal_nix_revisited/
+  # Shortly, adding pkg-config to buildInputs along with openssl fixes the issue.
+  nativeBuildInputs =
+    [
+      wrapGAppsHook4
+      pkg-config
+      gobject-introspection
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      desktopToDarwinBundle
+    ];
+
+  buildInputs = [
+    libadwaita
+    openssl
+    libxml2
+    nautilus-python
+    python3.pkgs.pygobject3
+  ];
+
+  buildTargets = [
+    "bindings"
+    "build"
+  ];
+
+  doCheck = false;
+  doInstallCheck = false;
+
+  installTargets = [
+    "desktop"
+    "install"
+  ];
+
+  postInstall = ''
+    install -Dm555 ./nautilus-extension/collision-extension.py -t $out/share/nautilus-python/extensions
+  '';
+
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { rev-prefix = "v"; })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "collision.shardLock" "./shard.lock")
+      {
+        command = [
+          (writeShellScript "update-lock" "cd $1; ${lib.getExe crystal2nix}")
+          ./.
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+      {
+        command = [
+          "rm"
+          "./shard.lock"
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+    ];
+    shardLock = runCommand "shard.lock" { inherit src; } ''
+      cp $src/shard.lock $out
+    '';
+  };
+
+  meta = with lib; {
+    description = "Check hashes for your files";
+    homepage = "https://github.com/GeopJr/Collision";
+    license = licenses.bsd2;
+    mainProgram = "collision";
+    maintainers = with maintainers; [ sund3RRR ];
+    teams = [ teams.gnome-circle ];
+  };
+}
diff --git a/pkgs/by-name/co/collision/shards.nix b/pkgs/by-name/co/collision/shards.nix
new file mode 100644
index 000000000000..ed6012d41382
--- /dev/null
+++ b/pkgs/by-name/co/collision/shards.nix
@@ -0,0 +1,42 @@
+{
+  blake3 = {
+    url = "https://github.com/geopjr/blake3.cr.git";
+    rev = "v1.4.0";
+    sha256 = "1kp3rqddcsjj15syfnfvsx694nmpjzxmgawnf7y7dxdakk3przlw";
+  };
+  gettext = {
+    url = "https://github.com/geopjr/gettext.cr.git";
+    rev = "v1.0.0";
+    sha256 = "1y27m4170rr4532j56grzhwbz8hj6z7j3zfkd0jnfwnsxclks1kc";
+  };
+  gi-crystal = {
+    url = "https://github.com/hugopl/gi-crystal.git";
+    rev = "v0.25.0";
+    sha256 = "0lgs85khg6yzmw7vnkjxygrga1618440hayjc51jmjcfh2lff1k2";
+  };
+  gtk4 = {
+    url = "https://github.com/hugopl/gtk4.cr.git";
+    rev = "v0.17.0";
+    sha256 = "0lv3nvsanxi4g2322zvkf1jxx5zgzaapk228vcw2cl0ja1drm06d";
+  };
+  harfbuzz = {
+    url = "https://github.com/hugopl/harfbuzz.cr.git";
+    rev = "v0.2.0";
+    sha256 = "06wgqxwyib5416yp53j2iwcbr3bl4jjxb1flm7z103l365par694";
+  };
+  libadwaita = {
+    url = "https://github.com/hugopl/libadwaita.cr.git";
+    rev = "v0.1.0";
+    sha256 = "13iqij1rwqdlsd9gls3gz4i4frlsda3yasdbbmrzpa8d3qm3p8yq";
+  };
+  non-blocking-spawn = {
+    url = "https://github.com/geopjr/non-blocking-spawn.git";
+    rev = "v1.1.0";
+    sha256 = "1h43gskannylaai4dz2sjb6rds2h6slm1krg88inan12silhp66c";
+  };
+  pango = {
+    url = "https://github.com/hugopl/pango.cr.git";
+    rev = "v0.3.1";
+    sha256 = "0xlf127flimnll875mcq92q7xsi975rrgdpcpmnrwllhdhfx9qmv";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76e6ac4d4106..00ec63b38109 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -351,8 +351,6 @@ with pkgs;
     perlPackages = perl538Packages;
   };
 
-  collision = callPackage ../applications/misc/collision { };
-
   coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
 
   copilot-language-server-fhs = copilot-language-server.fhs;
