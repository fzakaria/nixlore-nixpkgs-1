From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute2mac: rename from darwin.iproute2mac
Date: Sun, 08 Dec 2024 03:18:35 +0000
Message-ID: <363034.patch.51fe9136d9d0@nixpkgs.nixlore.dev>
In-Reply-To: <363034@nixpkgs.nixlore.dev>
References: <363034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363034/commits/51fe9136d9d08c2380142e11ebbb0cb195487006
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iproute2mac/package.nix       | 55 +++++++++++++++++++
 .../darwin/iproute2mac/default.nix            | 55 -------------------
 pkgs/top-level/darwin-aliases.nix             |  1 +
 pkgs/top-level/darwin-packages.nix            |  2 -
 4 files changed, 56 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ip/iproute2mac/package.nix
 delete mode 100644 pkgs/os-specific/darwin/iproute2mac/default.nix

diff --git a/pkgs/by-name/ip/iproute2mac/package.nix b/pkgs/by-name/ip/iproute2mac/package.nix
new file mode 100644
index 000000000000..8149580703c8
--- /dev/null
+++ b/pkgs/by-name/ip/iproute2mac/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  darwin,
+  makeWrapper,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.5.4";
+  pname = "iproute2mac";
+
+  src = fetchFromGitHub {
+    owner = "brona";
+    repo = "iproute2mac";
+    rev = "v${version}";
+    hash = "sha256-hmSqJ2gc0DOXUuFrp1ZG8usjFdo07zjV/1JLs5r/E04=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ python3 ];
+
+  postPatch = ''
+    substituteInPlace src/iproute2mac.py \
+      --replace-fail /sbin/ifconfig ${darwin.network_cmds}/bin/ifconfig \
+      --replace-fail /sbin/route ${darwin.network_cmds}/bin/route \
+      --replace-fail /usr/sbin/netstat ${darwin.network_cmds}/bin/netstat \
+      --replace-fail /usr/sbin/ndp ${darwin.network_cmds}/bin/ndp \
+      --replace-fail /usr/sbin/arp ${darwin.network_cmds}/bin/arp \
+      --replace-fail /usr/sbin/networksetup ${darwin.network_cmds}/bin/networksetup
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/libexec
+    install -D -m 755 src/iproute2mac.py $out/libexec/iproute2mac.py
+    install -D -m 755 src/ip.py $out/libexec/ip
+    install -D -m 755 src/bridge.py $out/libexec/bridge
+    makeWrapper $out/libexec/ip $out/bin/ip
+    makeWrapper $out/libexec/bridge $out/bin/bridge
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/brona/iproute2mac";
+    description = "CLI wrapper for basic network utilites on Mac OS X inspired with iproute2 on Linux systems - ip command";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jiegec ];
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/os-specific/darwin/iproute2mac/default.nix b/pkgs/os-specific/darwin/iproute2mac/default.nix
deleted file mode 100644
index 8149580703c8..000000000000
--- a/pkgs/os-specific/darwin/iproute2mac/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  darwin,
-  makeWrapper,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.5.4";
-  pname = "iproute2mac";
-
-  src = fetchFromGitHub {
-    owner = "brona";
-    repo = "iproute2mac";
-    rev = "v${version}";
-    hash = "sha256-hmSqJ2gc0DOXUuFrp1ZG8usjFdo07zjV/1JLs5r/E04=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [ python3 ];
-
-  postPatch = ''
-    substituteInPlace src/iproute2mac.py \
-      --replace-fail /sbin/ifconfig ${darwin.network_cmds}/bin/ifconfig \
-      --replace-fail /sbin/route ${darwin.network_cmds}/bin/route \
-      --replace-fail /usr/sbin/netstat ${darwin.network_cmds}/bin/netstat \
-      --replace-fail /usr/sbin/ndp ${darwin.network_cmds}/bin/ndp \
-      --replace-fail /usr/sbin/arp ${darwin.network_cmds}/bin/arp \
-      --replace-fail /usr/sbin/networksetup ${darwin.network_cmds}/bin/networksetup
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/libexec
-    install -D -m 755 src/iproute2mac.py $out/libexec/iproute2mac.py
-    install -D -m 755 src/ip.py $out/libexec/ip
-    install -D -m 755 src/bridge.py $out/libexec/bridge
-    makeWrapper $out/libexec/ip $out/bin/ip
-    makeWrapper $out/libexec/bridge $out/bin/bridge
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/brona/iproute2mac";
-    description = "CLI wrapper for basic network utilites on Mac OS X inspired with iproute2 on Linux systems - ip command";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jiegec ];
-    platforms = lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index 3bd8248805d2..20e1d681a29b 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -67,6 +67,7 @@ mapAliases ({
 
   insert_dylib = throw "'darwin.insert_dylib' has been renamed to 'insert-dylib'"; # added 2024-04-04
   ios-deploy = throw "'darwin.ios-deploy' has been renamed to 'ios-deploy'"; # added 2024-11-28
+  iproute2mac = lib.warnOnInstantiate "darwin.iproute2mac has been renamed to iproute2mac" pkgs.iproute2mac; # added 2024-12-08
 
   ### L ###
 
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 89e10d8b0ab0..b7c8644495a1 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -202,8 +202,6 @@ impure-cmds // apple-source-packages // apple-source-headers // stubs // {
     inherit (pkgs.llvmPackages) clang-unwrapped;
   };
 
-  iproute2mac = callPackage ../os-specific/darwin/iproute2mac { };
-
   lsusb = callPackage ../os-specific/darwin/lsusb { };
 
   openwith = callPackage ../os-specific/darwin/openwith { };
