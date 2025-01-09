From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librashader: init at 0.6.2
Date: Thu, 09 Jan 2025 03:34:58 +0000
Message-ID: <372278.patch.689ef062c5ca@nixpkgs.nixlore.dev>
In-Reply-To: <372278@nixpkgs.nixlore.dev>
References: <372278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372278/commits/689ef062c5cae90c6d5281d901b7b70b0c919d00
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librashader/package.nix       | 70 +++++++++++++++++++
 .../patches/fix-optional-dep-syntax.patch     | 31 ++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/li/librashader/package.nix
 create mode 100644 pkgs/by-name/li/librashader/patches/fix-optional-dep-syntax.patch

diff --git a/pkgs/by-name/li/librashader/package.nix b/pkgs/by-name/li/librashader/package.nix
new file mode 100644
index 000000000000..f840a949dcc0
--- /dev/null
+++ b/pkgs/by-name/li/librashader/package.nix
@@ -0,0 +1,70 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "librashader";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "SnowflakePowered";
+    repo = "librashader";
+    rev = "librashader-v0.6.2";
+    hash = "sha256-zkvCpQ5Cq3sDOspc12/gPmNi6hn/nBe1UfWrMGi/o0Q=";
+  };
+
+  patches = [
+    ./patches/fix-optional-dep-syntax.patch
+  ];
+
+  cargoHash = "sha256-eUZOFdbOPs81LAMEV4i6eYRN8NYVcnmble/L+ptx2EA=";
+
+  RUSTC_BOOTSTRAP = 1;
+
+  buildPhase = ''
+    runHook preBuild
+    cargo run -p librashader-build-script -- --profile optimized
+    runHook postBuild
+  '';
+
+  doCheck = false;
+
+  installPhase =
+    ''
+      runHook preInstall
+      cd target/optimized
+      mkdir -p $out/lib $out/include/librashader
+    ''
+    + (
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          install_name_tool -id $out/lib/librashader.dylib librashader.dylib
+          install -m755 librashader.dylib $out/lib/librashader.dylib
+        ''
+      else
+        ''
+          patchelf --set-soname librashader.so.2 librashader.so
+          install -m755 librashader.so $out/lib/librashader.so.2
+          ln -s $out/lib/librashader.so.2 $out/lib/librashader.so
+        ''
+    )
+    + ''
+      install -m644 librashader.h -t $out/include/librashader
+      install -m644 ../../include/librashader_ld.h -t $out/include/librashader
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "RetroArch Shaders for All";
+    homepage = "https://github.com/SnowflakePowered/librashader";
+    license = with lib.licenses; [
+      mpl20
+      gpl3Only
+    ];
+    maintainers = with lib.maintainers; [ nadiaholmquist ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/li/librashader/patches/fix-optional-dep-syntax.patch b/pkgs/by-name/li/librashader/patches/fix-optional-dep-syntax.patch
new file mode 100644
index 000000000000..166d7d6a3512
--- /dev/null
+++ b/pkgs/by-name/li/librashader/patches/fix-optional-dep-syntax.patch
@@ -0,0 +1,31 @@
+diff --git a/librashader-capi/Cargo.toml b/librashader-capi/Cargo.toml
+index 4a103ab7..38971ddb 100644
+--- a/librashader-capi/Cargo.toml
++++ b/librashader-capi/Cargo.toml
+@@ -17,12 +17,12 @@ crate-type = [ "cdylib", "staticlib" ]
+ [features]
+ default = ["runtime-all" ]
+ runtime-all = ["runtime-opengl", "runtime-d3d9", "runtime-d3d11", "runtime-d3d12", "runtime-vulkan", "runtime-metal"]
+-runtime-opengl = ["glow", "librashader/runtime-gl"]
+-runtime-d3d11 = ["windows", "librashader/runtime-d3d11", "windows/Win32_Graphics_Direct3D11"]
+-runtime-d3d12 = ["windows", "librashader/runtime-d3d12", "windows/Win32_Graphics_Direct3D12"]
+-runtime-d3d9 = ["windows", "librashader/runtime-d3d9", "windows/Win32_Graphics_Direct3D9"]
++runtime-opengl = ["dep:glow", "librashader/runtime-gl"]
++runtime-d3d11 = ["dep:windows", "librashader/runtime-d3d11", "windows/Win32_Graphics_Direct3D11"]
++runtime-d3d12 = ["dep:windows", "librashader/runtime-d3d12", "windows/Win32_Graphics_Direct3D12"]
++runtime-d3d9 = ["dep:windows", "librashader/runtime-d3d9", "windows/Win32_Graphics_Direct3D9"]
+ 
+-runtime-vulkan = ["ash", "librashader/runtime-vk"]
++runtime-vulkan = ["dep:ash", "librashader/runtime-vk"]
+ runtime-metal = ["__cbindgen_internal_objc", "librashader/runtime-metal"]
+ 
+ reflect-unstable = []
+@@ -33,7 +33,7 @@ __cbindgen_internal = ["runtime-all"]
+ 
+ # make runtime-metal depend on this, so its automatically implied.
+ # this will make cbindgen generate __OBJC__ ifdefs for metal functions.
+-__cbindgen_internal_objc = ["objc2-metal", "objc2"]
++__cbindgen_internal_objc = ["dep:objc2-metal", "dep:objc2"]
+ 
+ [dependencies]
+ thiserror = "2"
