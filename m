From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] highscore-blastem: init at 0-unstable-2025-06-28
Date: Thu, 26 Dec 2024 23:07:26 +0000
Message-ID: <368431.patch.ae4fd750b967@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431/commits/ae4fd750b9671ffb3df7b8fe2987164b1b23f77e
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-blastem/package.nix | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-blastem/package.nix

diff --git a/pkgs/by-name/hi/highscore-blastem/package.nix b/pkgs/by-name/hi/highscore-blastem/package.nix
new file mode 100644
index 000000000000..a8a60f13a6ad
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-blastem/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libhighscore,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-blastem";
+  version = "0-unstable-2025-06-28";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "blastem-highscore";
+    rev = "d19e9a8ddd0accf017f44dcc81bdd2661f63f25f";
+    hash = "sha256-KetitwqL4S0T4GayeTdwR5hG/LVUF+mJ8oGIN6XPLfU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/highscore";
+
+  postPatch = ''
+    patchShebangs gen-db.sh
+
+    substituteInPlace meson.build \
+      --replace-fail "run_command('git', 'describe', '--always', '--dirty').stdout().strip()" \
+        "'${finalAttrs.src.rev}'"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libhighscore
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of BlastEm to Highscore";
+    homepage = "https://github.com/highscore-emu/blastem-highscore";
+    license = lib.licenses.gpl3Plus;
+    inherit (libhighscore.meta) maintainers platforms;
+    badPlatforms = lib.platforms.aarch64;
+  };
+})
