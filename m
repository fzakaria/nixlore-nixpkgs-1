From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] umu-launcher-unwrapped: add a check phase
Date: Fri, 14 Feb 2025 07:57:35 +0000
Message-ID: <381975.patch.28d75e82baa6@nixpkgs.nixlore.dev>
In-Reply-To: <381975@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975/commits/28d75e82baa6fba0b68b77531813df006a86e33c
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../um/umu-launcher-unwrapped/package.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
index 637b7dda349f..967103de982f 100644
--- a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
@@ -7,6 +7,7 @@
   python3Packages,
   rustPlatform,
   scdoc,
+  writableTmpDirAsHomeHook,
   withTruststore ? true,
   withDeltaUpdates ? true,
 }:
@@ -26,6 +27,11 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-nU4xZn9NPd7NgexiaNYLdo4BCbH98duZ07XYeUiceP0=";
   };
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    python3Packages.pytestCheckHook
+  ];
+
   nativeBuildInputs = [
     cargo
     hatch
@@ -66,6 +72,17 @@ python3Packages.buildPythonPackage rec {
     "SHELL_INTERPRETER=${lib.getExe bash}"
   ];
 
+  disabledTests = [
+    # Broken? Asserts that $STEAM_RUNTIME_LIBRARY_PATH is non-empty
+    # Fails with AssertionError: '' is not true : Expected two elements in STEAM_RUNTIME_LIBRARY_PATHS
+    "test_game_drive_empty"
+    "test_game_drive_libpath_empty"
+
+    # Broken? Tests parse_args with no options (./umu_run.py)
+    # Fails with AssertionError: SystemExit not raised
+    "test_parse_args_noopts"
+  ];
+
   meta = {
     description = "Unified launcher for Windows games on Linux using the Steam Linux Runtime and Tools";
     changelog = "https://github.com/Open-Wine-Components/umu-launcher/releases/tag/${version}";
