From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] penguin-subtitle-player: init at 1.6.0
Date: Wed, 31 Jul 2024 14:42:23 +0000
Message-ID: <331312.patch.0e88eabaaa1d@nixpkgs.nixlore.dev>
In-Reply-To: <331312@nixpkgs.nixlore.dev>
References: <331312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331312/commits/0e88eabaaa1d7aaf655c0dbc85a08c8feba5e9eb
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pe/penguin-subtitle-player/package.nix    | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pe/penguin-subtitle-player/package.nix

diff --git a/pkgs/by-name/pe/penguin-subtitle-player/package.nix b/pkgs/by-name/pe/penguin-subtitle-player/package.nix
new file mode 100644
index 000000000000..d2eb9306fd20
--- /dev/null
+++ b/pkgs/by-name/pe/penguin-subtitle-player/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "penguin-subtitle-player";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "carsonip";
+    repo = "Penguin-Subtitle-Player";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-AhdShg/eWqF44W1r+KmcHzbGKF2TNSD/wPKj+x4oQkM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  buildInputs = [ qt5.qmake ];
+
+  meta = {
+    description = "Open-source, cross-platform and standalone subtitle player";
+    homepage = "https://github.com/carsonip/Penguin-Subtitle-Player";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ eljamm ];
+    platforms = lib.platforms.all;
+    mainProgram = "PenguinSubtitlePlayer";
+  };
+})
