From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xavs2: init at 1.4
Date: Sat, 24 Aug 2024 13:11:14 +0000
Message-ID: <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
In-Reply-To: <337010@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010/commits/2d6d7a58d88b9c283ae9309dff2926ea07db1ce2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xavs2/package.nix | 81 +++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/xa/xavs2/package.nix

diff --git a/pkgs/by-name/xa/xavs2/package.nix b/pkgs/by-name/xa/xavs2/package.nix
new file mode 100644
index 000000000000..594e43a59aec
--- /dev/null
+++ b/pkgs/by-name/xa/xavs2/package.nix
@@ -0,0 +1,81 @@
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
+  pname = "xavs2";
+  version = "1.4";
+
+  src = fetchFromGitHub {
+    owner = "pkuvcl";
+    repo = "xavs2";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-4w/WTXvRQbohKL+YALQCCYglHQKVvehlUYfitX/lLPw=";
+  };
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      "-Wno-incompatible-pointer-types"
+    ]
+    ++ lib.optionals (stdenv.cc.isClang || stdenv.cc.isZig) [
+      "-Wno-incompatible-function-pointer-types"
+    ]
+  );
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
+      "--system-libxavs2"
+    ];
+
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+    rm $lib/lib/*.a
+  '';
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
+    homepage = "https://github.com/pkuvcl/xavs2";
+    description = "Open-source encoder of AVS2-P2/IEEE1857.4 video coding standard";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xavs2";
+    pkgConfigModules = [ "xavs2" ];
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+    platforms = lib.platforms.all;
+  };
+})
