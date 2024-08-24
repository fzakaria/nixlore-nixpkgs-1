From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] davs2: init at 1.7
Date: Sat, 24 Aug 2024 13:11:15 +0000
Message-ID: <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
In-Reply-To: <337010@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010/commits/3ec64f388b4adc5b38c551e9dd4b47c61bbabf24
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davs2/package.nix | 68 +++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/da/davs2/package.nix

diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
new file mode 100644
index 000000000000..5c28a0f05b93
--- /dev/null
+++ b/pkgs/by-name/da/davs2/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  stdenv,
+  testers,
+  nasm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "davs2";
+  version = "1.7";
+
+  src = fetchFromGitHub {
+    owner = "pkuvcl";
+    repo = "davs2";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-SUY3arrVsFecMcbpmQP0+4rtcSRfQc6pzxZDcEuMWPU=";
+  };
+
+  postPatch = ''
+    substituteInPlace ./version.sh \
+      --replace-fail "date" 'date -ud "@$SOURCE_DATE_EPOCH"'
+  '';
+
+  preConfigure =
+    ''
+      # Generate version.h
+      ./version.sh
+      cd build/linux
+    ''
+    + lib.optionalString stdenv.hostPlatform.isx86 ''
+      # `AS' is set to the binutils assembler, but we need nasm
+      unset AS
+    '';
+
+  configureFlags =
+    [ "--cross-prefix=${stdenv.cc.targetPrefix}" ]
+    ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
+      (lib.enableFeature true "shared")
+      "--system-libdavs2"
+    ];
+
+  nativeBuildInputs = [
+    nasm
+  ];
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { };
+    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    homepage = "https://github.com/pkuvcl/davs2";
+    description = "Open-source decoder of AVS2-P2/IEEE1857.4 video coding standard";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "davs2";
+    pkgConfigModules = [ "davs2" ];
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+    platforms = lib.platforms.all;
+  };
+})
