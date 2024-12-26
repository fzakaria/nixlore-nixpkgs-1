From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] highscore-desmume: init at 0-unstable-2025-09-21
Date: Thu, 26 Dec 2024 23:07:28 +0000
Message-ID: <368431.patch.9a55984a11c2@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431/commits/9a55984a11c2d41fcf860c71eee51f8c921e2d06
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-desmume/package.nix | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-desmume/package.nix

diff --git a/pkgs/by-name/hi/highscore-desmume/package.nix b/pkgs/by-name/hi/highscore-desmume/package.nix
new file mode 100644
index 000000000000..1ab7b2d51d1b
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-desmume/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libhighscore,
+  libGL,
+  libX11,
+  SDL2,
+  libpcap,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-desmume";
+  version = "0-unstable-2025-09-21";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "desmume";
+    rev = "7d80d2a70850a5595ac8160e6dee5dea8b2fe293";
+    hash = "sha256-wpW8Y68qzuu6J51snw2slbD6cnceFzONG4kutBOeB8I=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/desmume/src/frontend/highscore";
+
+  postPatch = ''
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
+    libGL
+    libX11
+    SDL2
+    libpcap
+  ];
+
+  # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
+  hardeningDisable = [ "format" ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of DeSmuME to Highscore";
+    homepage = "https://github.com/highscore-emu/desmume";
+    license = lib.licenses.gpl2Plus;
+    inherit (libhighscore.meta) platforms maintainers;
+  };
+})
