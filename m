From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] seafile-server: 10.0.1 -> 11.0.12
Date: Mon, 10 Jun 2024 07:50:15 +0000
Message-ID: <318727.patch.e6e65f022cec@nixpkgs.nixlore.dev>
In-Reply-To: <318727@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727/commits/e6e65f022cec8774c55e4baebff93469eb55d8fa
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seafile-server/libevhtp.nix | 39 +++++++++
 pkgs/by-name/se/seafile-server/package.nix  | 93 +++++++++++++++++++++
 pkgs/servers/seafile-server/default.nix     | 78 -----------------
 pkgs/servers/seafile-server/libevhtp.nix    | 29 -------
 pkgs/top-level/all-packages.nix             |  2 -
 5 files changed, 132 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/by-name/se/seafile-server/libevhtp.nix
 create mode 100644 pkgs/by-name/se/seafile-server/package.nix
 delete mode 100644 pkgs/servers/seafile-server/default.nix
 delete mode 100644 pkgs/servers/seafile-server/libevhtp.nix

diff --git a/pkgs/by-name/se/seafile-server/libevhtp.nix b/pkgs/by-name/se/seafile-server/libevhtp.nix
new file mode 100644
index 000000000000..8eb1b3e22ff5
--- /dev/null
+++ b/pkgs/by-name/se/seafile-server/libevhtp.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  libevent,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libevhtp";
+  version = "unstable-2021-04-28";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "libevhtp";
+    rev = "18c649203f009ef1d77d6f8301eba09af3777adf";
+    sha256 = "1rf0jcy2lf8jbzpkhfgv289hc8zdy5zs6sn36k4vlqvilginxiid";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ libevent ];
+
+  cmakeFlags = [
+    "-DEVHTP_DISABLE_SSL=ON"
+    "-DEVHTP_BUILD_SHARED=ON"
+  ];
+
+  meta = with lib; {
+    description = "Create extremely-fast and secure embedded HTTP servers with ease";
+    homepage = "https://github.com/criticalstack/libevhtp";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      greizgh
+      schmittlauch
+      melvyn2
+    ];
+  };
+}
diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
new file mode 100644
index 000000000000..f9510c3c5fb6
--- /dev/null
+++ b/pkgs/by-name/se/seafile-server/package.nix
@@ -0,0 +1,93 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  autoreconfHook,
+  libuuid,
+  libmysqlclient,
+  sqlite,
+  glib,
+  libevent,
+  libsearpc,
+  openssl,
+  fuse,
+  libarchive,
+  libjwt,
+  curl,
+  which,
+  vala,
+  cmake,
+  oniguruma,
+  nixosTests,
+}:
+
+let
+  # seafile-server relies on a specific version of libevhtp.
+  # It contains non upstreamed patches and is forked off an outdated version.
+  libevhtp = import ./libevhtp.nix {
+    inherit
+      stdenv
+      lib
+      fetchFromGitHub
+      cmake
+      libevent
+      ;
+  };
+in
+stdenv.mkDerivation {
+  pname = "seafile-server";
+  version = "11.0.12";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seafile-server";
+    rev = "5e6c0974e6abe5d92b8ba1db41c6ddbc1029f2d5"; # using a fixed revision because upstream may re-tag releases :/
+    hash = "sha256-BVa4QZiHPkqRB5FvDlCSbEVxdnyxVy2KuCDb2orRMuI=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libuuid
+    libmysqlclient
+    sqlite
+    glib
+    libsearpc
+    libevent
+    python3
+    fuse
+    libarchive
+    libjwt
+    which
+    vala
+    libevhtp
+    oniguruma
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/seafile/sql
+    cp -r scripts/sql $out/share/seafile
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) seafile;
+  };
+
+  meta = with lib; {
+    description = "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
+    homepage = "https://github.com/haiwen/seafile-server";
+    license = licenses.agpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      greizgh
+      schmittlauch
+      melvyn2
+    ];
+    mainProgram = "seaf-server";
+  };
+}
diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
deleted file mode 100644
index 109484c467b4..000000000000
--- a/pkgs/servers/seafile-server/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, pkg-config
-, python3
-, autoreconfHook
-, libuuid
-, sqlite
-, glib
-, libevent
-, libsearpc
-, openssl
-, fuse
-, libarchive
-, libjwt
-, curl
-, which
-, vala
-, cmake
-, oniguruma
-, nixosTests
-}:
-
-let
-  # seafile-server relies on a specific version of libevhtp.
-  # It contains non upstreamed patches and is forked off an outdated version.
-  libevhtp = import ./libevhtp.nix {
-    inherit stdenv lib fetchFromGitHub cmake libevent;
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "seafile-server";
-  version = "10.0.1";
-
-  src = fetchFromGitHub {
-    owner = "haiwen";
-    repo = "seafile-server";
-    rev = "db09baec1b88fc131bf4453a808ab63a3fc714c9"; # using a fixed revision because upstream may re-tag releases :/
-    sha256 = "sha256-a5vtJcbnaYzq6/3xmhbWk23BZ+Wil/Tb/q22ML4bDqs=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-
-  buildInputs = [
-    libuuid
-    sqlite
-    openssl
-    glib
-    libsearpc
-    libevent
-    python3
-    fuse
-    libarchive
-    libjwt
-    curl
-    which
-    vala
-    libevhtp
-    oniguruma
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/seafile/sql
-    cp -r scripts/sql $out/share/seafile
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) seafile;
-  };
-
-  meta = with lib; {
-    description = "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
-    homepage = "https://github.com/haiwen/seafile-server";
-    license = licenses.agpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ greizgh schmittlauch ];
-  };
-}
diff --git a/pkgs/servers/seafile-server/libevhtp.nix b/pkgs/servers/seafile-server/libevhtp.nix
deleted file mode 100644
index 97cdc0804faa..000000000000
--- a/pkgs/servers/seafile-server/libevhtp.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, cmake, libevent }:
-
-stdenv.mkDerivation rec {
-  pname = "libevhtp";
-  version = "unstable-2021-04-28";
-
-  src = fetchFromGitHub {
-    owner = "haiwen";
-    repo = "libevhtp";
-    rev = "18c649203f009ef1d77d6f8301eba09af3777adf";
-    sha256 = "1rf0jcy2lf8jbzpkhfgv289hc8zdy5zs6sn36k4vlqvilginxiid";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ libevent ];
-
-  cmakeFlags = [
-    "-DEVHTP_DISABLE_SSL=ON"
-    "-DEVHTP_BUILD_SHARED=ON"
-  ];
-
-  meta = with lib; {
-    description = "Create extremely-fast and secure embedded HTTP servers with ease";
-    homepage = "https://github.com/criticalstack/libevhtp";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ greizgh schmittlauch ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b79143c50a5f..d639820fd492 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38250,8 +38250,6 @@ with pkgs;
 
   sct = callPackage ../tools/X11/sct { };
 
-  seafile-server = callPackage ../servers/seafile-server { };
-
   seafile-shared = callPackage ../misc/seafile-shared { };
 
   ser2net = callPackage ../servers/ser2net { };
