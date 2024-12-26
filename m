From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] highscore-mednafen: init at 0-unstable-2025-12-28
Date: Thu, 26 Dec 2024 23:07:31 +0000
Message-ID: <368431.patch.e0ad0092208a@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431/commits/e0ad0092208a0e193fd67766bee25e8fb7400917
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/hi/highscore-mednafen/package.nix | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-mednafen/package.nix

diff --git a/pkgs/by-name/hi/highscore-mednafen/package.nix b/pkgs/by-name/hi/highscore-mednafen/package.nix
new file mode 100644
index 000000000000..27283551044a
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-mednafen/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libhighscore,
+  zstd,
+  libchdr,
+  libvorbis,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-mednafen";
+  version = "0-unstable-2025-12-28";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "mednafen-highscore";
+    rev = "58404782e3f69186c7be821a880cf1442b240f2f";
+    hash = "sha256-FXSfBAPpi+Ch9vuPQf6nqLMKxvrbXG+6F5HHaU9fs2s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/highscore";
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "run_command('git', 'describe', '--always', '--dirty', check: false).stdout().strip()" \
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
+    zstd
+    libchdr
+    libvorbis
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of Mednafen to Highscore";
+    homepage = "https://github.com/highscore-emu/mednafen-highscore";
+    license = lib.licenses.gpl2Plus;
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+})
