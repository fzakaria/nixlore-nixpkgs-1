From: "Artur Manuel" <balkenix@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dr-robotniks-ring-racers: init at 2.3
Date: Fri, 23 Aug 2024 04:40:31 +0000
Message-ID: <336691.patch.927b435d87d1@nixpkgs.nixlore.dev>
In-Reply-To: <336691@nixpkgs.nixlore.dev>
References: <336691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336691/commits/927b435d87d14d5dc77d12e4c449d20750e5b718
X-GitHub-Login: amadalusia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dr/dr-robotniks-ring-racers/package.nix   | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/dr/dr-robotniks-ring-racers/package.nix

diff --git a/pkgs/by-name/dr/dr-robotniks-ring-racers/package.nix b/pkgs/by-name/dr/dr-robotniks-ring-racers/package.nix
new file mode 100644
index 000000000000..69ab3a6d483c
--- /dev/null
+++ b/pkgs/by-name/dr/dr-robotniks-ring-racers/package.nix
@@ -0,0 +1,67 @@
+{
+  clangStdenv,
+  fetchgit,
+  lib,
+  cmake,
+  zlib,
+  curl,
+  libpng,
+  libogg,
+  libvorbis,
+  libvpx,
+  libyuv,
+  SDL2,
+  makeWrapper,
+  fetchzip,
+}:
+let
+  pname = "dr-robotniks-ring-racers";
+  version = "2.3";
+  assets = fetchzip {
+    curlOptsList = [ "-L" ];
+    stripRoot = false;
+    url = "https://github.com/KartKrewDev/RingRacers/releases/download/v${version}/Dr.Robotnik.s-Ring-Racers-v${version}-Assets.zip";
+    hash = "sha256-sHeI1E6uNF0gBNd1e1AU/JT9wyZdkCQgYLiMPZqXAVc=";
+  };
+in
+clangStdenv.mkDerivation {
+  inherit pname version;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    zlib
+    curl
+    libpng
+    libogg
+    libvorbis
+    libvpx
+    libyuv
+    SDL2
+    makeWrapper
+  ];
+
+  src = fetchgit {
+    url = "https://git.do.srb2.org/KartKrew/RingRacers.git";
+    rev = "03241a13c5b22f567577c2cb06c4bbfb2f8e3cc9";
+    hash = "sha256-X2rSwZOEHtnSJBpu+Xf2vkxGUAZSNSXi6GCuGlM6jhY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"/bin "$out"/share/games
+    install -Dm755 bin/ringracers "$out"/bin
+    cp -R ${assets} "$out"/share/games/RingRacers
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.kartkrew.org/";
+    description = "Dr. Robotnik’s Ring Racers is a Technical Kart Racer, drawing inspiration from antigrav racers, fighting games, and traditional-style kart racing.";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.amadalusia ];
+    platforms = lib.platforms.unix;
+  };
+}
