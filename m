From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] highscore-nestopia: init at 0-unstable-2025-12-30
Date: Thu, 26 Dec 2024 23:07:34 +0000
Message-ID: <368431.patch.6635a9b5c256@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431/commits/6635a9b5c256b0ce887089f079547cbed550250c
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/hi/highscore-nestopia/package.nix | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-nestopia/package.nix

diff --git a/pkgs/by-name/hi/highscore-nestopia/package.nix b/pkgs/by-name/hi/highscore-nestopia/package.nix
new file mode 100644
index 000000000000..ca8046c548af
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-nestopia/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  libhighscore,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-nestopia";
+  version = "0-unstable-2025-12-30";
+
+  src = fetchFromGitLab {
+    owner = "highscore-emu";
+    repo = "nestopia";
+    rev = "529e69b6e577f42a246c8fa44ef7f3095647adaf";
+    hash = "sha256-2aBEtut6AShP1Nz0BqNTFD3/gN2cj5PY8JL8WbLE7XE=";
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
+    description = "Port of Nestopia to Highscore";
+    homepage = "https://gitlab.com/highscore-emu/nestopia";
+    license = lib.licenses.gpl2Plus;
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+})
