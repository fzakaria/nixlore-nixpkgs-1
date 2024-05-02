From: "arkannon" <arkannon@arkmac.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Finished syntax on netcloud-client-bin
Date: Thu, 02 May 2024 04:09:42 +0000
Message-ID: <308428.patch.4a79952414af@nixpkgs.nixlore.dev>
In-Reply-To: <308428@nixpkgs.nixlore.dev>
References: <308428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308428/commits/4a79952414af530a8826b515d8b0c3e45d0413c2
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nextcloud-client-bin/default.nix          |  2 +
 .../nextcloud-client-bin/generic.nix          | 50 +++++++++++++++++++
 .../nextcloud-client-bin-darwin.nix           |  7 +++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/networking/nextcloud-client-bin/default.nix
 create mode 100644 pkgs/applications/networking/nextcloud-client-bin/generic.nix
 create mode 100644 pkgs/applications/networking/nextcloud-client-bin/nextcloud-client-bin-darwin.nix

diff --git a/pkgs/applications/networking/nextcloud-client-bin/default.nix b/pkgs/applications/networking/nextcloud-client-bin/default.nix
new file mode 100644
index 000000000000..62b661d12e68
--- /dev/null
+++ b/pkgs/applications/networking/nextcloud-client-bin/default.nix
@@ -0,0 +1,2 @@
+{ callPackage, targetPlatform }:
+callPackage ./nextcloud-client-bin-darwin.nix { }
diff --git a/pkgs/applications/networking/nextcloud-client-bin/generic.nix b/pkgs/applications/networking/nextcloud-client-bin/generic.nix
new file mode 100644
index 000000000000..4d68f9427e94
--- /dev/null
+++ b/pkgs/applications/networking/nextcloud-client-bin/generic.nix
@@ -0,0 +1,50 @@
+{ darwin
+, p7zip
+, libarchive
+, stdenv
+, lib
+, fetchurl
+}:
+{ pname, version, url, hash }:
+
+let
+  inherit (stdenv) targetPlatform;
+  ARCH = if targetPlatform.isArch64 then "arm64" else "x64";
+in stdenv.mkDerivation rec {
+  inherit pname version;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  unpackPhase = lib.optionalString stdenv.isDarwin
+  ''
+    7z x $src
+    bsdtar -xf Payload~
+  '';
+
+  nativeBuildInputs = lib.optionalString stdenv.isDarwin [
+    p7zip
+    libarchive
+  ];
+
+  installPhase = lib.optionalString stdenv.isDarwin
+  ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    ls
+    cp -R Applications/Nextcloud.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://nextcloud.com";
+    license = licenses.gpl2Plus;
+    maintainers = [  ];
+    platforms = platforms.darwin;
+    mainProgrm = "nextcloud";
+  };
+}
+
diff --git a/pkgs/applications/networking/nextcloud-client-bin/nextcloud-client-bin-darwin.nix b/pkgs/applications/networking/nextcloud-client-bin/nextcloud-client-bin-darwin.nix
new file mode 100644
index 000000000000..0594023f6429
--- /dev/null
+++ b/pkgs/applications/networking/nextcloud-client-bin/nextcloud-client-bin-darwin.nix
@@ -0,0 +1,7 @@
+{ callPackage }:
+callPackage ./generic.nix { } rec {
+  pname = "nextcloud-client-bin";
+  version = "3.13.0";
+  url = "https://github.com/nextcloud-releases/desktop/releases/latest/download/Nextcloud-3.13.0.pkg";
+  hash = "sha256-xqrOJxkFCQcTN7N0ZEjT85zn+u/o/fJUMZdaMBizls0=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d6d04d8de07..aba0edcb6fc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11018,6 +11018,8 @@ with pkgs;
 
   nextcloud-client = libsForQt5.callPackage ../applications/networking/nextcloud-client { };
 
+  nextcloud-client-bin = callPackage ../applications/networking/nextcloud-client-bin { };
+
   nextcloud-news-updater = callPackage ../servers/nextcloud/news-updater.nix { };
 
   nextcloud-notify_push = callPackage ../servers/nextcloud/notify_push.nix { };
