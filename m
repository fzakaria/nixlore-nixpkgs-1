From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ubridge: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Sun, 22 Sep 2024 18:20:10 +0000
Message-ID: <343775.patch.69ed950c468f@nixpkgs.nixlore.dev>
In-Reply-To: <343775@nixpkgs.nixlore.dev>
References: <343775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343775/commits/69ed950c468f808e1b5ed3326d592d77ca625f02
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubridge/package.nix       | 57 ++++++++++++++++++++++
 pkgs/tools/networking/ubridge/default.nix | 58 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 57 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/ub/ubridge/package.nix
 delete mode 100644 pkgs/tools/networking/ubridge/default.nix

diff --git a/pkgs/by-name/ub/ubridge/package.nix b/pkgs/by-name/ub/ubridge/package.nix
new file mode 100644
index 000000000000..d52d32fa881f
--- /dev/null
+++ b/pkgs/by-name/ub/ubridge/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libpcap,
+  testers,
+  ubridge,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ubridge";
+  version = "0.9.18";
+
+  src = fetchFromGitHub {
+    owner = "GNS3";
+    repo = "ubridge";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Vo57Yw5E4AdUt9MFlFEcRcDkIDG3aQfISIzsC6E05kk=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "/usr/local/bin" "$out/bin" \
+      --replace-fail "setcap" "#setcap"
+  '';
+
+  buildInputs = [ libpcap ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -Dm755 ubridge $out/bin/ubridge
+
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = ubridge;
+    command = "ubridge -v";
+  };
+
+  meta = with lib; {
+    description = "Bridge for UDP tunnels, Ethernet, TAP, and VMnet interfaces";
+    longDescription = ''
+      uBridge is a simple application to create user-land bridges between
+      various technologies. Currently bridging between UDP tunnels, Ethernet
+      and TAP interfaces is supported. Packet capture is also supported.
+    '';
+    homepage = "https://github.com/GNS3/ubridge";
+    changelog = "https://github.com/GNS3/ubridge/releases/tag/v${version}";
+    license = licenses.gpl3Plus;
+    mainProgram = "ubridge";
+    maintainers = with maintainers; [ primeos ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/tools/networking/ubridge/default.nix b/pkgs/tools/networking/ubridge/default.nix
deleted file mode 100644
index 085ee4f76d0a..000000000000
--- a/pkgs/tools/networking/ubridge/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, libpcap
-, testers
-, ubridge
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ubridge";
-  version = "0.9.18";
-
-  src = fetchFromGitHub {
-    owner = "GNS3";
-    repo = "ubridge";
-    rev = "v${version}";
-    sha256 = "0jg66jhhpv4c9340fsdp64hf9h253i8r81fknxa0gq241ripp3jn";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "/usr/local/bin" "$out/bin" \
-      --replace "setcap" "#setcap"
-  '';
-
-  buildInputs = [ libpcap ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    install -Dm755 ubridge $out/bin/ubridge
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = ubridge;
-      command = "ubridge -v";
-    };
-  };
-
-  meta = with lib; {
-    description = "Bridge for UDP tunnels, Ethernet, TAP, and VMnet interfaces";
-    longDescription = ''
-      uBridge is a simple application to create user-land bridges between
-      various technologies. Currently bridging between UDP tunnels, Ethernet
-      and TAP interfaces is supported. Packet capture is also supported.
-    '';
-    inherit (src.meta) homepage;
-    changelog = "https://github.com/GNS3/ubridge/releases/tag/v${version}";
-    license = licenses.gpl3Plus;
-    mainProgram = "ubridge";
-    maintainers = with maintainers; [ primeos ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66b9c28eeff2..b823f2aa24a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13306,8 +13306,6 @@ with pkgs;
 
   ubpm = libsForQt5.callPackage ../applications/misc/ubpm { };
 
-  ubridge = callPackage ../tools/networking/ubridge { };
-
   ubertooth = callPackage ../applications/radio/ubertooth { };
 
   ucarp = callPackage ../servers/ucarp { };
