From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] highscore-sameboy: init at 0-unstable-2025-12-31
Date: Thu, 26 Dec 2024 23:07:37 +0000
Message-ID: <368431.patch.6fd31a6770fc@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431/commits/6fd31a6770fc6282bb308b7a49ee2d305c42dd85
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-sameboy/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-sameboy/package.nix

diff --git a/pkgs/by-name/hi/highscore-sameboy/package.nix b/pkgs/by-name/hi/highscore-sameboy/package.nix
new file mode 100644
index 000000000000..037aa861820b
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-sameboy/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  rgbds,
+  libhighscore,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-sameboy";
+  version = "0-unstable-2025-12-31";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "SameBoy";
+    rev = "80e1d0b5aef4098539979a4670882d590ac9a1ca";
+    hash = "sha256-Fp9GODDu0170NoCHCfX5+vs8hQccS/P1N4jM+L784+o=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/highscore";
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "run_command('git', 'describe', '--always', '--dirty', '--match', ''', check: false).stdout().strip()" \
+        "'${finalAttrs.src.rev}'"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    rgbds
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
+    description = "Port of SameBoy to Highscore";
+    homepage = "https://github.com/highscore-emu/SameBoy";
+    license = lib.licenses.mit;
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+})
