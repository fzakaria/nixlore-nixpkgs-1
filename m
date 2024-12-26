From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] highscore-bsnes: init at 0-unstable-2025-12-17
Date: Thu, 26 Dec 2024 23:07:27 +0000
Message-ID: <368431.patch.dd87e22f4503@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431/commits/dd87e22f4503584aad143a4879c948a762fb6b96
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-bsnes/package.nix | 58 +++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-bsnes/package.nix

diff --git a/pkgs/by-name/hi/highscore-bsnes/package.nix b/pkgs/by-name/hi/highscore-bsnes/package.nix
new file mode 100644
index 000000000000..de023330065e
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-bsnes/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libhighscore,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-bsnes";
+  version = "0-unstable-2025-12-23";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "bsnes";
+    rev = "df88234e314f97a2ca124df1982e4bd39f6fcea0";
+    hash = "sha256-QI9mRvcsPkVBhUZlhchgGVPROj7HAqgtHHnbHVzIIBI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/bsnes";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libhighscore
+  ];
+
+  makeFlags = [
+    "target=highscore"
+    "binary=library"
+    "build=performance"
+    "local=false"
+    "platform=linux"
+  ];
+
+  installFlags = [
+    "libdir=${placeholder "out"}/lib"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = unstableGitUpdater {
+    url = finalAttrs.src.gitRepoUrl;
+  };
+
+  meta = {
+    description = "Port of bsnes to Highscore";
+    homepage = "https://github.com/highscore-emu/bsnes";
+    license = with lib.licenses; [
+      gpl2Plus
+      mit
+    ];
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+})
