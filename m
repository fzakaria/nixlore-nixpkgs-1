From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mediamtx: move to by-name
Date: Wed, 09 Oct 2024 15:46:20 +0000
Message-ID: <347519.patch.c24886ed8a31@nixpkgs.nixlore.dev>
In-Reply-To: <347519@nixpkgs.nixlore.dev>
References: <347519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347519/commits/c24886ed8a31263c9580f2e2c3559ffce69fb9e0
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediamtx/package.nix | 49 ++++++++++++++++++++++++++++
 pkgs/servers/mediamtx/default.nix    | 49 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/me/mediamtx/package.nix
 delete mode 100644 pkgs/servers/mediamtx/default.nix

diff --git a/pkgs/by-name/me/mediamtx/package.nix b/pkgs/by-name/me/mediamtx/package.nix
new file mode 100644
index 000000000000..58c3bab2b160
--- /dev/null
+++ b/pkgs/by-name/me/mediamtx/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  buildGoModule,
+  nixosTests,
+}:
+
+let
+  hlsJs = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/hls.js@v1.5.15/dist/hls.min.js";
+    hash = "sha256-qRwhj9krOcLJKbGghAC8joXfNKXUdN7OkgEDosUWdd8=";
+  };
+in
+buildGoModule rec {
+  pname = "mediamtx";
+  # check for hls.js version updates in internal/servers/hls/hlsjsdownloader/VERSION
+  version = "1.9.1";
+
+  src = fetchFromGitHub {
+    owner = "bluenviron";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-DCt0P0DHlWFAQ5i4+7U5+Q2XcCPlSZrlj+Ljcyg/Wj0=";
+  };
+
+  vendorHash = "sha256-YKNNQPEdO8K7Lpm/S86GKD3QcNcyvwZSrBspZJMJ78Y=";
+
+  postPatch = ''
+    cp ${hlsJs} internal/servers/hls/hls.min.js
+  '';
+
+  # Tests need docker
+  doCheck = false;
+
+  ldflags = [ "-X github.com/bluenviron/mediamtx/internal/core.version=v${version}" ];
+
+  passthru.tests = {
+    inherit (nixosTests) mediamtx;
+  };
+
+  meta = with lib; {
+    description = "Ready-to-use RTSP server and RTSP proxy that allows to read and publish video and audio streams";
+    inherit (src.meta) homepage;
+    license = licenses.mit;
+    mainProgram = "mediamtx";
+    maintainers = with maintainers; [ fpletz ];
+  };
+}
diff --git a/pkgs/servers/mediamtx/default.nix b/pkgs/servers/mediamtx/default.nix
deleted file mode 100644
index 58c3bab2b160..000000000000
--- a/pkgs/servers/mediamtx/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchurl,
-  buildGoModule,
-  nixosTests,
-}:
-
-let
-  hlsJs = fetchurl {
-    url = "https://cdn.jsdelivr.net/npm/hls.js@v1.5.15/dist/hls.min.js";
-    hash = "sha256-qRwhj9krOcLJKbGghAC8joXfNKXUdN7OkgEDosUWdd8=";
-  };
-in
-buildGoModule rec {
-  pname = "mediamtx";
-  # check for hls.js version updates in internal/servers/hls/hlsjsdownloader/VERSION
-  version = "1.9.1";
-
-  src = fetchFromGitHub {
-    owner = "bluenviron";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-DCt0P0DHlWFAQ5i4+7U5+Q2XcCPlSZrlj+Ljcyg/Wj0=";
-  };
-
-  vendorHash = "sha256-YKNNQPEdO8K7Lpm/S86GKD3QcNcyvwZSrBspZJMJ78Y=";
-
-  postPatch = ''
-    cp ${hlsJs} internal/servers/hls/hls.min.js
-  '';
-
-  # Tests need docker
-  doCheck = false;
-
-  ldflags = [ "-X github.com/bluenviron/mediamtx/internal/core.version=v${version}" ];
-
-  passthru.tests = {
-    inherit (nixosTests) mediamtx;
-  };
-
-  meta = with lib; {
-    description = "Ready-to-use RTSP server and RTSP proxy that allows to read and publish video and audio streams";
-    inherit (src.meta) homepage;
-    license = licenses.mit;
-    mainProgram = "mediamtx";
-    maintainers = with maintainers; [ fpletz ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bf494982ab4..d860f366bdf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26381,8 +26381,6 @@ with pkgs;
 
   rojo = callPackage ../development/tools/rojo { };
 
-  mediamtx = callPackage ../servers/mediamtx { };
-
   rtkit = callPackage ../os-specific/linux/rtkit { };
 
   rt-tests = callPackage ../os-specific/linux/rt-tests { };
