From: "Lux" <lux@lux.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bugdom: init at 4.0.0
Date: Mon, 08 Jan 2024 12:54:12 +0000
Message-ID: <279599.patch.07dfda42f678@nixpkgs.nixlore.dev>
In-Reply-To: <279599@nixpkgs.nixlore.dev>
References: <279599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279599/commits/07dfda42f67854e69eeed462318300909958fe54
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/bu/bugdom2/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/bu/bugdom2/package.nix

diff --git a/pkgs/by-name/bu/bugdom2/package.nix b/pkgs/by-name/bu/bugdom2/package.nix
new file mode 100644
index 000000000000..5b8c4864ee71
--- /dev/null
+++ b/pkgs/by-name/bu/bugdom2/package.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchFromGitHub, SDL2, cmake, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "bugdom2";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jorio";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-+Snw5B5DPhzLPxKu9cThO/CNwoffNkSCLat1h1xRdAM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    SDL2
+  ];
+
+  buildInputs = [
+    SDL2
+  ];
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin"
+    mkdir -p "$out/share/Bugdom2"
+    mv Data "$out/share/Bugdom2/"
+    install -Dm644 ReadMe.txt "$out/share/doc/bugdom2-${version}/ReadMe.txt"
+    install -Dm755 {.,$out/bin}/Bugdom2
+    wrapProgram $out/bin/Bugdom2 --chdir "$out/share/Bugdom2"
+    install -Dm644 $src/packaging/io.jor.bugdom2.desktop $out/share/applications/io.jor.bugdom2.desktop
+    install -Dm644 $src/packaging/io.jor.bugdom2.png $out/share/pixmaps/io.jor.bugdom2.png
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A port of Pangea Softwares 2002 game Bugdom 2 to modern operating systems";
+    homepage = "https://github.com/jorio/Bugdom2";
+    license = licenses.cc-by-sa-40;
+    maintainers = with maintainers; [ lux ];
+    platforms = platforms.linux;
+    mainProgram = "Bugdom2";
+  };
+}
