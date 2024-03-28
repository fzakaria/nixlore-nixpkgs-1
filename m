From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libtoxcore: move to pkgs/by-name
Date: Thu, 28 Mar 2024 02:30:54 +0000
Message-ID: <299633.patch.81e18dae4fb9@nixpkgs.nixlore.dev>
In-Reply-To: <299633@nixpkgs.nixlore.dev>
References: <299633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299633/commits/81e18dae4fb9a2d53b4831c34f814169595fd5f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtoxcore/package.nix        | 61 +++++++++++++++++++
 .../libraries/libtoxcore/default.nix          | 61 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/li/libtoxcore/package.nix
 delete mode 100644 pkgs/development/libraries/libtoxcore/default.nix

diff --git a/pkgs/by-name/li/libtoxcore/package.nix b/pkgs/by-name/li/libtoxcore/package.nix
new file mode 100644
index 000000000000..87d6633f124e
--- /dev/null
+++ b/pkgs/by-name/li/libtoxcore/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchurl
+, cmake
+, libsodium
+, ncurses
+, libopus
+, libvpx
+, check
+, libconfig
+, pkg-config
+}:
+
+let buildToxAV = !stdenv.isAarch32;
+in stdenv.mkDerivation rec {
+  pname = "libtoxcore";
+  version = "0.2.18";
+
+  src =
+    # We need the prepared sources tarball.
+    fetchurl {
+      url =
+        "https://github.com/TokTok/c-toxcore/releases/download/v${version}/c-toxcore-${version}.tar.gz";
+      sha256 = "sha256-8pQFN5mIY1k+KLxqa19W8JZ19s2KKDJre8MbSDbAiUI=";
+    };
+
+  cmakeFlags = [
+    "-DDHT_BOOTSTRAP=ON"
+    "-DBOOTSTRAP_DAEMON=ON"
+  ] ++ lib.optional buildToxAV "-DMUST_BUILD_TOXAV=ON";
+
+  buildInputs = [
+    libsodium
+    ncurses
+    libconfig
+  ] ++ lib.optionals buildToxAV [
+    libopus
+    libvpx
+  ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  doCheck = true;
+  nativeCheckInputs = [ check ];
+
+  postInstall = ''
+    substituteInPlace $out/lib/pkgconfig/toxcore.pc \
+      --replace '=''${prefix}/' '=' \
+
+  '';
+  # We might be getting the wrong pkg-config file anyway:
+  # https://github.com/TokTok/c-toxcore/issues/2334
+
+  meta = with lib; {
+    description = "P2P FOSS instant messaging application aimed to replace Skype";
+    homepage = "https://tox.chat";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ peterhoeg ehmry ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/libtoxcore/default.nix b/pkgs/development/libraries/libtoxcore/default.nix
deleted file mode 100644
index 87d6633f124e..000000000000
--- a/pkgs/development/libraries/libtoxcore/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, cmake
-, libsodium
-, ncurses
-, libopus
-, libvpx
-, check
-, libconfig
-, pkg-config
-}:
-
-let buildToxAV = !stdenv.isAarch32;
-in stdenv.mkDerivation rec {
-  pname = "libtoxcore";
-  version = "0.2.18";
-
-  src =
-    # We need the prepared sources tarball.
-    fetchurl {
-      url =
-        "https://github.com/TokTok/c-toxcore/releases/download/v${version}/c-toxcore-${version}.tar.gz";
-      sha256 = "sha256-8pQFN5mIY1k+KLxqa19W8JZ19s2KKDJre8MbSDbAiUI=";
-    };
-
-  cmakeFlags = [
-    "-DDHT_BOOTSTRAP=ON"
-    "-DBOOTSTRAP_DAEMON=ON"
-  ] ++ lib.optional buildToxAV "-DMUST_BUILD_TOXAV=ON";
-
-  buildInputs = [
-    libsodium
-    ncurses
-    libconfig
-  ] ++ lib.optionals buildToxAV [
-    libopus
-    libvpx
-  ];
-
-  nativeBuildInputs = [ cmake pkg-config ];
-
-  doCheck = true;
-  nativeCheckInputs = [ check ];
-
-  postInstall = ''
-    substituteInPlace $out/lib/pkgconfig/toxcore.pc \
-      --replace '=''${prefix}/' '=' \
-
-  '';
-  # We might be getting the wrong pkg-config file anyway:
-  # https://github.com/TokTok/c-toxcore/issues/2334
-
-  meta = with lib; {
-    description = "P2P FOSS instant messaging application aimed to replace Skype";
-    homepage = "https://tox.chat";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ peterhoeg ehmry ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 818a3c4f5e7b..8ae75e89f77f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23131,8 +23131,6 @@ with pkgs;
 
   libtorrent-rasterbar = libtorrent-rasterbar-2_0_x;
 
-  libtoxcore = callPackage ../development/libraries/libtoxcore { };
-
   libtpms = callPackage ../tools/security/libtpms { };
 
   libtap = callPackage ../development/libraries/libtap { };
