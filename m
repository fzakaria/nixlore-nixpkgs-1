From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] keeperfx: init at 1.4.0
Date: Fri, 11 Dec 2026 20:00:46 +0000
Message-ID: <600991.patch.8248cff1aa49@nixpkgs.nixlore.dev>
In-Reply-To: <600991@nixpkgs.nixlore.dev>
References: <600991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600991/commits/8248cff1aa49158e75808d690201cd551a30a42c
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ke/keeperfx/package.nix | 69 ++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ke/keeperfx/package.nix

diff --git a/pkgs/by-name/ke/keeperfx/package.nix b/pkgs/by-name/ke/keeperfx/package.nix
new file mode 100644
index 000000000000..fb826c534331
--- /dev/null
+++ b/pkgs/by-name/ke/keeperfx/package.nix
@@ -0,0 +1,69 @@
+{
+  cmake,
+  fetchFromGitHub,
+  git,
+  lib,
+  libpulseaudio,
+  libsndfile,
+  libtiff,
+  libwebp,
+  pkg-config,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_net,
+  stdenv,
+  alsa-lib,
+  enet
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "keeperfx";
+  version = "1.4.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dkfans";
+    repo = "keeperfx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4ejMhN0mvsbtrY36VP8AznGjD4WGAfIBwe+K0O9PWbo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    git
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_net
+    libsndfile
+    libwebp
+    libtiff
+    libpulseaudio
+    alsa-lib
+    enet
+  ];
+
+  buildPhase = ''
+    ls -lah
+  '';
+
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://keeperfx.net";
+    description = "KeeperFX is an open-source remake and fan expansion of Dungeon Keeper.";
+    changelog = "https://github.com/dkfans/keeperfx/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    platforms = lib.platforms.all;
+  };
+})
