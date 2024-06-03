From: "Zebreus" <lennart@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shoreline: init at 0-unstable-2021-08-21
Date: Mon, 03 Jun 2024 15:12:10 +0000
Message-ID: <316938.patch.26b1c14ebba4@nixpkgs.nixlore.dev>
In-Reply-To: <316938@nixpkgs.nixlore.dev>
References: <316938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316938/commits/26b1c14ebba41f0b1635b14f0262bb883c49aaf7
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shoreline/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sh/shoreline/package.nix

diff --git a/pkgs/by-name/sh/shoreline/package.nix b/pkgs/by-name/sh/shoreline/package.nix
new file mode 100644
index 000000000000..b0eac0002385
--- /dev/null
+++ b/pkgs/by-name/sh/shoreline/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  pkg-config,
+  imagemagick,
+  fetchFromGitHub,
+  SDL2,
+  numactl,
+  libvncserver,
+  freetype,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation {
+  pname = "shoreline";
+  version = "0-unstable-2021-08-24";
+
+  src = fetchFromGitHub {
+    owner = "TobleMiner";
+    repo = "shoreline";
+    rev = "05a2bbfb4559090727c51673e1fb47d20eac5672";
+    hash = "sha256-fWzk1gM8vmqkM9hwl6Jnut2AAMQQ91hAYu41xgoI1Jk=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    SDL2
+    numactl
+    libvncserver
+    freetype
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -D shoreline $out/bin/shoreline
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Very fast (200+ Gbit/s) pixelflut server written in C with full IPv6 support";
+    homepage = "https://github.com/TobleMiner/shoreline";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zebreus ];
+    platforms = lib.platforms.linux;
+    mainProgram = "shoreline";
+  };
+}
