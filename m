From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anarch: init at 1.0-unstable-2023-09-08
Date: Sun, 09 Feb 2025 20:12:01 +0000
Message-ID: <380714.patch.f0e6d1f1825d@nixpkgs.nixlore.dev>
In-Reply-To: <380714@nixpkgs.nixlore.dev>
References: <380714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380714/commits/f0e6d1f1825dc94bf3aab06b5ee4ff03e32dd0d4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anarch/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/an/anarch/package.nix

diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
new file mode 100644
index 000000000000..811fe5e253d9
--- /dev/null
+++ b/pkgs/by-name/an/anarch/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  SDL2,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "anarch";
+  version = "1.0-unstable-2023-09-08";
+
+  src = fetchFromGitLab {
+    owner = "drummyfish";
+    repo = "anarch";
+    rev = "6f90562161200682459e772f1dacb747f23c5f95";
+    hash = "sha256-KmuJruzQRFunhwUGz3bHhXgtD2m4+5Vk0n7xhzVBMWs=";
+  };
+
+  buildInputs = [
+    SDL2
+    xorg.libXcursor
+    xorg.libXrandr
+    xorg.libXfixes
+    xorg.libXext
+    xorg.libXi
+    xorg.libXScrnSaver
+  ];
+
+  # upstream is an error-prone make/build script
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -O3 -o anarch main_sdl.c $(sdl2-config --cflags --libs)
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 anarch $out/bin/anarch
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://drummyfish.gitlab.io/anarch/";
+    description = "Suckless FPS game";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    license = lib.licenses.cc0;
+    platforms = lib.platforms.unix;
+    mainProgram = "anarch";
+  };
+})
