From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "cosmic-randr: use mold linker"
Date: Tue, 08 Apr 2025 08:53:35 +0000
Message-ID: <397041.patch.199b079684a9@nixpkgs.nixlore.dev>
In-Reply-To: <397041@nixpkgs.nixlore.dev>
References: <397041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397041/commits/199b079684a9ea0127e6a544e6de614b4aaff4de
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 801b31bb362705233a52c364cef9a7328667ab24.

In Nixpkgs, we consider the linker a property of the platform.
Individual packages should not be using toolchains other than the ones
that are part of the platform without a strong justification.  In this
case, the only justification appears to have been that upstream uses
this linker.  Just like we don't force every package whose upstream
happens to use Clang in their own builds to build with Clang in
Nixpkgs rather than the platform compiler, upstream's choice alone
isn't grounds for overriding the platform linker here.
---
 pkgs/by-name/co/cosmic-randr/package.nix | 100 +++++++++++------------
 1 file changed, 46 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
index e8115fad0f15..34444fe33e2c 100644
--- a/pkgs/by-name/co/cosmic-randr/package.nix
+++ b/pkgs/by-name/co/cosmic-randr/package.nix
@@ -1,73 +1,65 @@
 {
   lib,
   stdenv,
-  stdenvAdapters,
   fetchFromGitHub,
   rustPlatform,
   just,
   pkg-config,
   wayland,
   nix-update-script,
-
-  withMoldLinker ? stdenv.targetPlatform.isLinux,
 }:
 
-rustPlatform.buildRustPackage.override
-  { stdenv = if withMoldLinker then stdenvAdapters.useMoldLinker stdenv else stdenv; }
-  (finalAttrs: {
-    pname = "cosmic-randr";
-    version = "1.0.0-alpha.6";
-
-    src = fetchFromGitHub {
-      owner = "pop-os";
-      repo = "cosmic-randr";
-      tag = "epoch-${finalAttrs.version}";
-      hash = "sha256-Sqxe+vKonsK9MmJGtbrZHE7frfrjkHXysm0WQt7WSU4=";
-    };
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-randr";
+  version = "1.0.0-alpha.6";
 
-    useFetchCargoVendor = true;
-    cargoHash = "sha256-UQ/fhjUiniVeHRQYulYko4OxcWB6UhFuxH1dVAfAzIY=";
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic-randr";
+    tag = "epoch-${finalAttrs.version}";
+    hash = "sha256-Sqxe+vKonsK9MmJGtbrZHE7frfrjkHXysm0WQt7WSU4=";
+  };
 
-    nativeBuildInputs = [
-      just
-      pkg-config
-    ];
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-UQ/fhjUiniVeHRQYulYko4OxcWB6UhFuxH1dVAfAzIY=";
 
-    buildInputs = [ wayland ];
+  nativeBuildInputs = [
+    just
+    pkg-config
+  ];
 
-    dontUseJustBuild = true;
-    dontUseJustCheck = true;
+  buildInputs = [ wayland ];
 
-    justFlags = [
-      "--set"
-      "prefix"
-      (placeholder "out")
-      "--set"
-      "bin-src"
-      "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-randr"
-    ];
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
 
-    env."CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" =
-      lib.optionalString withMoldLinker "-C link-arg=-fuse-ld=mold";
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "bin-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-randr"
+  ];
 
-    passthru.updateScript = nix-update-script {
-      extraArgs = [
-        "--version"
-        "unstable"
-        "--version-regex"
-        "epoch-(.*)"
-      ];
-    };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "unstable"
+      "--version-regex"
+      "epoch-(.*)"
+    ];
+  };
 
-    meta = {
-      homepage = "https://github.com/pop-os/cosmic-randr";
-      description = "Library and utility for displaying and configuring Wayland outputs";
-      license = lib.licenses.mpl20;
-      maintainers = with lib.maintainers; [
-        nyabinary
-        HeitorAugustoLN
-      ];
-      platforms = lib.platforms.linux;
-      mainProgram = "cosmic-randr";
-    };
-  })
+  meta = {
+    homepage = "https://github.com/pop-os/cosmic-randr";
+    description = "Library and utility for displaying and configuring Wayland outputs";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      nyabinary
+      HeitorAugustoLN
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "cosmic-randr";
+  };
+})
