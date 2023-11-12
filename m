From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitbox: init at 4.46.3
Date: Sun, 12 Nov 2023 15:26:49 +0000
Message-ID: <267064.patch.ae165c04aeeb@nixpkgs.nixlore.dev>
In-Reply-To: <267064@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064/commits/ae165c04aeebb4a332d292c98a36fdcb8b2f2239
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitbox/genassets.patch        | 13 +++
 pkgs/by-name/bi/bitbox/package.nix            | 89 +++++++++++++++++++
 .../bitbox/rules.d/51-hid-digitalbitbox.rules |  1 +
 .../bitbox/rules.d/52-hid-digitalbitbox.rules |  1 +
 .../bi/bitbox/rules.d/53-hid-bitbox02.rules   |  1 +
 .../bi/bitbox/rules.d/54-hid-bitbox02.rules   |  1 +
 6 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitbox/genassets.patch
 create mode 100644 pkgs/by-name/bi/bitbox/package.nix
 create mode 100644 pkgs/by-name/bi/bitbox/rules.d/51-hid-digitalbitbox.rules
 create mode 100644 pkgs/by-name/bi/bitbox/rules.d/52-hid-digitalbitbox.rules
 create mode 100644 pkgs/by-name/bi/bitbox/rules.d/53-hid-bitbox02.rules
 create mode 100644 pkgs/by-name/bi/bitbox/rules.d/54-hid-bitbox02.rules

diff --git a/pkgs/by-name/bi/bitbox/genassets.patch b/pkgs/by-name/bi/bitbox/genassets.patch
new file mode 100644
index 000000000000..0c09f22ec6ea
--- /dev/null
+++ b/pkgs/by-name/bi/bitbox/genassets.patch
@@ -0,0 +1,13 @@
+diff --git a/frontends/qt/genassets.sh b/frontends/qt/genassets.sh
+index 4b1ba87be..b5a9ad279 100755
+--- a/frontends/qt/genassets.sh
++++ b/frontends/qt/genassets.sh
+@@ -20,7 +20,7 @@ if [ ! -d ../web/build ]; then
+ fi
+ 
+ echo '<!DOCTYPE RCC><RCC version="1.0"><qresource>' > assets.qrc
+-/usr/bin/find ../web/build/ -maxdepth 3 -type f | sed -e "s|../web/build/||" | awk '{ print "<file alias=\"" $1 "\">../web/build/" $1 "</file>" '} >> assets.qrc
++find ../web/build/ -maxdepth 3 -type f | sort | sed -e "s|../web/build/||" | awk '{ print "<file alias=\"" $1 "\">../web/build/" $1 "</file>" '} >> assets.qrc
+ 
+ echo '<file alias="trayicon.png">resources/trayicon.png</file>' >> assets.qrc
+ echo '</qresource></RCC>' >> assets.qrc
diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
new file mode 100644
index 000000000000..b59bad835f55
--- /dev/null
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildNpmPackage,
+  clang,
+  go,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bitbox";
+  version = "4.46.3";
+
+  src = fetchFromGitHub {
+    owner = "BitBoxSwiss";
+    repo = "bitbox-wallet-app";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-2oGVQ022NGOHLo7TBdeXG3ng1nYW8fyLwSV0hJdAl9I=";
+  };
+
+  patches = [
+    ./genassets.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace frontends/qt/resources/linux/usr/share/applications/bitbox.desktop \
+        --replace-fail 'Exec=BitBox %u' 'Exec=bitbox %u'
+  '';
+
+  dontConfigure = true;
+
+  passthru.web = buildNpmPackage {
+    pname = "bitbox-web";
+    inherit version;
+    inherit src;
+    sourceRoot = "source/frontends/web";
+    npmDepsHash = "sha256-w98wwKHiZtor5ivKd+sh5K8HnAepu6cw9RyVJ+eTq3k=";
+    installPhase = "cp -r build $out";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    ln -s ${passthru.web} frontends/web/build
+    export GOCACHE=$TMPDIR/go-cache
+    cd frontends/qt
+    make -C server linux
+    ./genassets.sh
+    qmake -o build/Makefile
+    cd build
+    make
+    cd ../../..
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r frontends/qt/resources/linux/usr/share $out
+    mkdir $out/{bin,lib}
+    cp frontends/qt/build/BitBox $out/bin/bitbox
+    cp frontends/qt/build/assets.rcc $out/bin
+    cp frontends/qt/server/libserver.so $out/lib
+    install -Dt $out/lib/udev/rules.d ${./rules.d}/*
+
+    runHook postInstall
+  '';
+
+  buildInputs = [ libsForQt5.qtwebengine ];
+
+  nativeBuildInputs = [
+    clang
+    go
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "Companion app for the BitBox02 hardware wallet";
+    homepage = "https://bitbox.swiss/app/";
+    license = lib.licenses.asl20;
+    mainProgram = "bitbox";
+    maintainers = [ lib.maintainers.tensor5 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/bi/bitbox/rules.d/51-hid-digitalbitbox.rules b/pkgs/by-name/bi/bitbox/rules.d/51-hid-digitalbitbox.rules
new file mode 100644
index 000000000000..94c86203afaf
--- /dev/null
+++ b/pkgs/by-name/bi/bitbox/rules.d/51-hid-digitalbitbox.rules
@@ -0,0 +1 @@
+SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
diff --git a/pkgs/by-name/bi/bitbox/rules.d/52-hid-digitalbitbox.rules b/pkgs/by-name/bi/bitbox/rules.d/52-hid-digitalbitbox.rules
new file mode 100644
index 000000000000..84fe717211d5
--- /dev/null
+++ b/pkgs/by-name/bi/bitbox/rules.d/52-hid-digitalbitbox.rules
@@ -0,0 +1 @@
+KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
diff --git a/pkgs/by-name/bi/bitbox/rules.d/53-hid-bitbox02.rules b/pkgs/by-name/bi/bitbox/rules.d/53-hid-bitbox02.rules
new file mode 100644
index 000000000000..2daffc03bad2
--- /dev/null
+++ b/pkgs/by-name/bi/bitbox/rules.d/53-hid-bitbox02.rules
@@ -0,0 +1 @@
+SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="bitbox02_%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2403"
diff --git a/pkgs/by-name/bi/bitbox/rules.d/54-hid-bitbox02.rules b/pkgs/by-name/bi/bitbox/rules.d/54-hid-bitbox02.rules
new file mode 100644
index 000000000000..1b74e4774304
--- /dev/null
+++ b/pkgs/by-name/bi/bitbox/rules.d/54-hid-bitbox02.rules
@@ -0,0 +1 @@
+KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2403", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="bitbox02-%n"
