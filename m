From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] cosmic-randr: use mold linker
Date: Sun, 02 Mar 2025 22:32:58 +0000
Message-ID: <386496.patch.801b31bb3627@nixpkgs.nixlore.dev>
In-Reply-To: <386496@nixpkgs.nixlore.dev>
References: <386496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386496/commits/801b31bb362705233a52c364cef9a7328667ab24
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-randr/package.nix | 100 ++++++++++++-----------
 1 file changed, 54 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
index 92e96e25c270..ce99615b10ec 100644
--- a/pkgs/by-name/co/cosmic-randr/package.nix
+++ b/pkgs/by-name/co/cosmic-randr/package.nix
@@ -1,65 +1,73 @@
 {
   lib,
   stdenv,
+  stdenvAdapters,
   fetchFromGitHub,
   rustPlatform,
   just,
   pkg-config,
   wayland,
   nix-update-script,
-}:
 
-rustPlatform.buildRustPackage rec {
-  pname = "cosmic-randr";
-  version = "1.0.0-alpha.6";
+  withMoldLinker ? stdenv.targetPlatform.isLinux,
+}:
 
-  src = fetchFromGitHub {
-    owner = "pop-os";
-    repo = "cosmic-randr";
-    tag = "epoch-${version}";
-    hash = "sha256-Sqxe+vKonsK9MmJGtbrZHE7frfrjkHXysm0WQt7WSU4=";
-  };
+rustPlatform.buildRustPackage.override
+  { stdenv = if withMoldLinker then stdenvAdapters.useMoldLinker stdenv else stdenv; }
+  rec {
+    pname = "cosmic-randr";
+    version = "1.0.0-alpha.6";
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-UQ/fhjUiniVeHRQYulYko4OxcWB6UhFuxH1dVAfAzIY=";
+    src = fetchFromGitHub {
+      owner = "pop-os";
+      repo = "cosmic-randr";
+      tag = "epoch-${version}";
+      hash = "sha256-Sqxe+vKonsK9MmJGtbrZHE7frfrjkHXysm0WQt7WSU4=";
+    };
 
-  nativeBuildInputs = [
-    just
-    pkg-config
-  ];
+    useFetchCargoVendor = true;
+    cargoHash = "sha256-UQ/fhjUiniVeHRQYulYko4OxcWB6UhFuxH1dVAfAzIY=";
 
-  buildInputs = [ wayland ];
+    nativeBuildInputs = [
+      just
+      pkg-config
+    ];
 
-  dontUseJustBuild = true;
-  dontUseJustCheck = true;
+    buildInputs = [ wayland ];
 
-  justFlags = [
-    "--set"
-    "prefix"
-    (placeholder "out")
-    "--set"
-    "bin-src"
-    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-randr"
-  ];
+    dontUseJustBuild = true;
+    dontUseJustCheck = true;
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version"
-      "unstable"
-      "--version-regex"
-      "epoch-(.*)"
+    justFlags = [
+      "--set"
+      "prefix"
+      (placeholder "out")
+      "--set"
+      "bin-src"
+      "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-randr"
     ];
-  };
 
-  meta = {
-    homepage = "https://github.com/pop-os/cosmic-randr";
-    description = "Library and utility for displaying and configuring Wayland outputs";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      nyabinary
-      HeitorAugustoLN
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "cosmic-randr";
-  };
-}
+    env."CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" =
+      lib.optionalString withMoldLinker "-C link-arg=-fuse-ld=mold";
+
+    passthru.updateScript = nix-update-script {
+      extraArgs = [
+        "--version"
+        "unstable"
+        "--version-regex"
+        "epoch-(.*)"
+      ];
+    };
+
+    meta = {
+      homepage = "https://github.com/pop-os/cosmic-randr";
+      description = "Library and utility for displaying and configuring Wayland outputs";
+      license = lib.licenses.mpl20;
+      maintainers = with lib.maintainers; [
+        nyabinary
+        HeitorAugustoLN
+      ];
+      platforms = lib.platforms.linux;
+      mainProgram = "cosmic-randr";
+    };
+  }
