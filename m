From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vangers: init at 2.0-unstable-2024-09-30
Date: Sun, 02 Feb 2025 13:53:44 +0000
Message-ID: <378824.patch.830a2ca72eb0@nixpkgs.nixlore.dev>
In-Reply-To: <378824@nixpkgs.nixlore.dev>
References: <378824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378824/commits/830a2ca72eb06ff87c1f851cec637feaedebd30f
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vangers/clunk.nix   | 31 ++++++++++++++++
 pkgs/by-name/va/vangers/package.nix | 55 +++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/va/vangers/clunk.nix
 create mode 100644 pkgs/by-name/va/vangers/package.nix

diff --git a/pkgs/by-name/va/vangers/clunk.nix b/pkgs/by-name/va/vangers/clunk.nix
new file mode 100644
index 000000000000..4f0c7fb94fdb
--- /dev/null
+++ b/pkgs/by-name/va/vangers/clunk.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  SDL2,
+}:
+
+stdenv.mkDerivation {
+  pname = "clunk";
+  version = "1.0-unstable-2020-06-25";
+
+  src = fetchFromGitHub {
+    owner = "stalkerg";
+    repo = "clunk";
+    rev = "6d4cbbe1b6f1e202b9945d20073952b254e8d530";
+    hash = "sha256-cz6v7rQYIoLf53Od7THmDPmBfhn8DBP7+uOIZRF0gc8=";
+  };
+
+  buildInputs = [ SDL2 ];
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Clunk - real-time binaural sound generation library. Versions for Vangers game. Porting to SDL2 and fix some errors";
+    homepage = "https://github.com/stalkerg/clunk";
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
+  };
+
+}
diff --git a/pkgs/by-name/va/vangers/package.nix b/pkgs/by-name/va/vangers/package.nix
new file mode 100644
index 000000000000..41f8ead4f737
--- /dev/null
+++ b/pkgs/by-name/va/vangers/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  callPackage,
+  stdenv,
+  cmake,
+  SDL2,
+  SDL2_net,
+  libogg,
+  libvorbis,
+  ffmpeg,
+  zlib,
+}:
+
+let
+  clunk = callPackage ./clunk.nix { };
+in
+stdenv.mkDerivation {
+  pname = "vangers";
+  version = "2.0-unstable-2024-09-30";
+
+  src = fetchFromGitHub {
+    owner = "KranX";
+    repo = "Vangers";
+    rev = "72145feed605856c6711bbbcb4f9db99db3434fd";
+    hash = "sha256-IhCQh60wBzaRsj72Y8NUHrv9lvss0fmgHjzrO/subOI=";
+  };
+
+  buildInputs = [
+    SDL2
+    SDL2_net
+    libogg
+    libvorbis
+    ffmpeg
+    clunk
+    zlib
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -T -m755 server/vangers_server $out/bin/vangers_server
+    install -T -m755 src/vangers $out/bin/vangers
+    install -T -m755 surmap/surmap $out/bin/surmap
+  '';
+
+  meta = {
+    description = "The video game that combines elements of the racing and role-playing genres";
+    homepage = "https://github.com/KranX/Vangers";
+    mainProgram = "vangers";
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
+  };
+}
