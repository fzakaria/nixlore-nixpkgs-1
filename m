From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nfd: move to by-name
Date: Mon, 29 Jul 2024 16:48:09 +0000
Message-ID: <330897.patch.18258fbd151f@nixpkgs.nixlore.dev>
In-Reply-To: <330897@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897/commits/18258fbd151f64a170d3e85b0ae735da6102e368
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfd/package.nix | 55 +++++++++++++++++++++++++++++++++
 pkgs/servers/nfd/default.nix    | 55 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/nf/nfd/package.nix
 delete mode 100644 pkgs/servers/nfd/default.nix

diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
new file mode 100644
index 000000000000..49730f44848d
--- /dev/null
+++ b/pkgs/by-name/nf/nfd/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  boost,
+  fetchFromGitHub,
+  libpcap,
+  ndn-cxx,
+  openssl,
+  pkg-config,
+  sphinx,
+  systemd,
+  wafHook,
+  websocketpp,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withWebSocket ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nfd";
+  version = "24.07";
+
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = "NFD";
+    rev = "NFD-${version}";
+    hash = "sha256-HbKPO3gwQWOZf4QZE+N7tAiqsNl1GrcwE4EUGjWmf5s=";
+  };
+
+  prePatch = lib.optional withWebSocket ''
+    ln -s ${websocketpp}/include/websocketpp websocketpp
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    sphinx
+    wafHook
+  ];
+  buildInputs = [
+    libpcap
+    ndn-cxx
+    openssl
+  ] ++ lib.optional withWebSocket websocketpp ++ lib.optional withSystemd systemd;
+  wafConfigureFlags = [
+    "--boost-includes=${boost.dev}/include"
+    "--boost-libs=${boost.out}/lib"
+  ] ++ lib.optional (!withWebSocket) "--without-websocket";
+
+  meta = with lib; {
+    homepage = "https://named-data.net/";
+    description = "Named Data Networking (NDN) Forwarding Daemon";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ bertof ];
+  };
+}
diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
deleted file mode 100644
index 49730f44848d..000000000000
--- a/pkgs/servers/nfd/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  boost,
-  fetchFromGitHub,
-  libpcap,
-  ndn-cxx,
-  openssl,
-  pkg-config,
-  sphinx,
-  systemd,
-  wafHook,
-  websocketpp,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  withWebSocket ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nfd";
-  version = "24.07";
-
-  src = fetchFromGitHub {
-    owner = "named-data";
-    repo = "NFD";
-    rev = "NFD-${version}";
-    hash = "sha256-HbKPO3gwQWOZf4QZE+N7tAiqsNl1GrcwE4EUGjWmf5s=";
-  };
-
-  prePatch = lib.optional withWebSocket ''
-    ln -s ${websocketpp}/include/websocketpp websocketpp
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    sphinx
-    wafHook
-  ];
-  buildInputs = [
-    libpcap
-    ndn-cxx
-    openssl
-  ] ++ lib.optional withWebSocket websocketpp ++ lib.optional withSystemd systemd;
-  wafConfigureFlags = [
-    "--boost-includes=${boost.dev}/include"
-    "--boost-libs=${boost.out}/lib"
-  ] ++ lib.optional (!withWebSocket) "--without-websocket";
-
-  meta = with lib; {
-    homepage = "https://named-data.net/";
-    description = "Named Data Networking (NDN) Forwarding Daemon";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ bertof ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dab216d9cd91..69f09f096d13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19207,8 +19207,6 @@ with pkgs;
     cudaPackages = cudaPackages_11;
   };
 
-  nfd = callPackage ../servers/nfd { };
-
   cddlib = callPackage ../development/libraries/cddlib { };
 
   cdk-go = callPackage ../tools/security/cdk-go { };
