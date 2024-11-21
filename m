From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] collision: move to by-name
Date: Thu, 21 Nov 2024 07:28:15 +0000
Message-ID: <357786.patch.b31ad9e49ed8@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/b31ad9e49ed89cf0be280f2f74a8b9a3ffd5b642
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/collision/default.nix | 91 --------------------
 pkgs/applications/misc/collision/shards.nix  | 42 ---------
 pkgs/by-name/co/collision/package.nix        | 91 ++++++++++++++++++++
 pkgs/by-name/co/collision/shards.nix         | 42 +++++++++
 pkgs/top-level/all-packages.nix              |  1 -
 5 files changed, 133 insertions(+), 134 deletions(-)
 delete mode 100644 pkgs/applications/misc/collision/default.nix
 delete mode 100644 pkgs/applications/misc/collision/shards.nix
 create mode 100644 pkgs/by-name/co/collision/package.nix
 create mode 100644 pkgs/by-name/co/collision/shards.nix

diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
deleted file mode 100644
index 1f05eb614f0d..000000000000
--- a/pkgs/applications/misc/collision/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, crystal
-, wrapGAppsHook4
-, desktopToDarwinBundle
-, gobject-introspection
-, nautilus-python
-, python3
-, libadwaita
-, openssl
-, libxml2
-, pkg-config
-, gitUpdater
-, _experimental-update-script-combinators
-, runCommand
-, crystal2nix
-, writeShellScript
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
-  nativeBuildInputs = [ wrapGAppsHook4 pkg-config gobject-introspection ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
-
-  buildInputs = [
-    libadwaita
-    openssl
-    libxml2
-    nautilus-python
-    python3.pkgs.pygobject3
-  ];
-
-  buildTargets = ["bindings" "build"];
-
-  doCheck = false;
-  doInstallCheck = false;
-
-  installTargets = ["desktop" "install"];
-
-  postInstall = ''
-      install -Dm555 ./nautilus-extension/collision-extension.py -t $out/share/nautilus-python/extensions
-  '';
-
-  passthru = {
-    updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { rev-prefix = "v"; })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "collision.shardLock" ./shard.lock)
-      { command = [ (writeShellScript "update-lock" "cd $1; ${lib.getExe crystal2nix}") ./. ]; supportedFeatures = [ "silent" ]; }
-      { command = [ "rm" ./shard.lock ]; supportedFeatures = [ "silent" ]; }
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
index 000000000000..1f05eb614f0d
--- /dev/null
+++ b/pkgs/by-name/co/collision/package.nix
@@ -0,0 +1,91 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, crystal
+, wrapGAppsHook4
+, desktopToDarwinBundle
+, gobject-introspection
+, nautilus-python
+, python3
+, libadwaita
+, openssl
+, libxml2
+, pkg-config
+, gitUpdater
+, _experimental-update-script-combinators
+, runCommand
+, crystal2nix
+, writeShellScript
+}:
+
+crystal.buildCrystalPackage rec {
+  pname = "Collision";
+  version = "3.9.0";
+
+  src = fetchFromGitHub {
+    owner = "GeopJr";
+    repo = "Collision";
+    rev = "v${version}";
+    hash = "sha256-c/74LzDM63w5zW8z2T8o4Efvuzj791/zTSKEDN32uak=";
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
+    cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug
+    cd ../.. && mkdir bin/ && cp lib/gi-crystal/bin/gi-crystal bin/
+  '';
+
+  # Crystal compiler has a strange issue with OpenSSL. The project will not compile due to
+  # main_module:(.text+0x6f0): undefined reference to `SSL_library_init'
+  # There is an explanation for this https://danilafe.com/blog/crystal_nix_revisited/
+  # Shortly, adding pkg-config to buildInputs along with openssl fixes the issue.
+
+  nativeBuildInputs = [ wrapGAppsHook4 pkg-config gobject-introspection ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  buildInputs = [
+    libadwaita
+    openssl
+    libxml2
+    nautilus-python
+    python3.pkgs.pygobject3
+  ];
+
+  buildTargets = ["bindings" "build"];
+
+  doCheck = false;
+  doInstallCheck = false;
+
+  installTargets = ["desktop" "install"];
+
+  postInstall = ''
+      install -Dm555 ./nautilus-extension/collision-extension.py -t $out/share/nautilus-python/extensions
+  '';
+
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { rev-prefix = "v"; })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "collision.shardLock" ./shard.lock)
+      { command = [ (writeShellScript "update-lock" "cd $1; ${lib.getExe crystal2nix}") ./. ]; supportedFeatures = [ "silent" ]; }
+      { command = [ "rm" ./shard.lock ]; supportedFeatures = [ "silent" ]; }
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
+  };
+}
diff --git a/pkgs/by-name/co/collision/shards.nix b/pkgs/by-name/co/collision/shards.nix
new file mode 100644
index 000000000000..92de6b8655b2
--- /dev/null
+++ b/pkgs/by-name/co/collision/shards.nix
@@ -0,0 +1,42 @@
+{
+  blake3 = {
+    url = "https://github.com/geopjr/blake3.cr.git";
+    rev = "v1.3.0";
+    sha256 = "0pc3h7b5gfkmxlw708qaqjfzjvv5ig3iwxxainq6pwfhpff4a5wd";
+  };
+  gettext = {
+    url = "https://github.com/geopjr/gettext.cr.git";
+    rev = "v1.0.0";
+    sha256 = "1y27m4170rr4532j56grzhwbz8hj6z7j3zfkd0jnfwnsxclks1kc";
+  };
+  gi-crystal = {
+    url = "https://github.com/hugopl/gi-crystal.git";
+    rev = "v0.24.0";
+    sha256 = "0x356xn35008l573qhyl1sdddc9cc5i3bsa4c7865kgq9521ifyh";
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
+    url = "https://github.com/geopjr/libadwaita.cr.git";
+    rev = "cffabb56e911d2a90c53c2fd14d6bd08bf5ac446";
+    sha256 = "0gcq04vgxg0vff9fcalgzq9phq0y76diihkzhlfn91bdxwkx7rl3";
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
index af30ad35f7c6..802bbff800ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -301,7 +301,6 @@ with pkgs;
 
   coldsnap = callPackage ../tools/admin/coldsnap { };
 
-  collision = callPackage ../applications/misc/collision { };
 
   coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
 
