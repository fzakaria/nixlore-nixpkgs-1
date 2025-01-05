From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli-visualizer: Remove
Date: Sun, 05 Jan 2025 07:19:45 +0000
Message-ID: <371072.patch.1b45b6de5467@nixpkgs.nixlore.dev>
In-Reply-To: <371072@nixpkgs.nixlore.dev>
References: <371072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371072/commits/1b45b6de5467744b1bbad1433bcf3eefb124d363
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source at

    github.com/dpayne/cli-visualizer

as well as the github profile of the author is 404.

Lets just hope they're alright and nothing happened to them.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/cl/cli-visualizer/package.nix | 53 ----------------------
 1 file changed, 53 deletions(-)
 delete mode 100644 pkgs/by-name/cl/cli-visualizer/package.nix

diff --git a/pkgs/by-name/cl/cli-visualizer/package.nix b/pkgs/by-name/cl/cli-visualizer/package.nix
deleted file mode 100644
index 5fa6cd2f5143..000000000000
--- a/pkgs/by-name/cl/cli-visualizer/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  fftw,
-  ncurses5,
-  libpulseaudio,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.8";
-  pname = "cli-visualizer";
-
-  src = fetchFromGitHub {
-    owner = "dpayne";
-    repo = "cli-visualizer";
-    rev = "v${version}";
-    sha256 = "003mbbwsz43mg3d7llphpypqa9g7rs1p1cdbqi1mbc2bfrc1gcq2";
-  };
-
-  postPatch = ''
-    sed '1i#include <cmath>' -i src/Transformer/SpectrumCircleTransformer.cpp
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-  ];
-
-  buildInputs = [
-    fftw
-    ncurses5
-    libpulseaudio
-  ];
-
-  buildFlags = [ "ENABLE_PULSE=1" ];
-
-  postInstall = ''
-    # See https://github.com/dpayne/cli-visualizer/issues/62#issuecomment-330738075
-    wrapProgram $out/bin/vis --set TERM rxvt-256color
-  '';
-
-  meta = {
-    homepage = "https://github.com/dpayne/cli-visualizer";
-    description = "CLI based audio visualizer";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.matthiasbeyer ];
-    platforms = with lib.platforms; linux;
-    mainProgram = "vis";
-  };
-}
