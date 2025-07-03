From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-weather: init at 0-unstable-2025-08-23
Date: Thu, 03 Jul 2025 11:19:48 +0000
Message-ID: <422056.patch.2dd69fd52ed4@nixpkgs.nixlore.dev>
In-Reply-To: <422056@nixpkgs.nixlore.dev>
References: <422056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422056/commits/2dd69fd52ed4a904844d9b61f68d877caa3a3a93
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-applet-weather/package.nix  | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-applet-weather/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
new file mode 100644
index 000000000000..28a22afe9552
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  libcosmicAppHook,
+  just,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage {
+  pname = "cosmic-ext-applet-weather";
+  version = "0-unstable-2025-08-23";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "cosmic-ext-applet-weather";
+    rev = "f613c9dd156e84290765c34ca98ff8ede3b530fa";
+    hash = "sha256-VHCgMw4nWTKAbanEnMS/xCUzEW3NeWGmVkBqU2bJP/c=";
+  };
+
+  cargoHash = "sha256-CS4P1DHzTmkZdANw6UQsB0kjKTeaf3cAQ/2EiPHSg7g=";
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    just
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "cargo-target-dir"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch=HEAD"
+    ];
+  };
+
+  meta = {
+    description = "Simple weather info applet for COSMIC";
+    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-weather";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-applet-weather";
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+  };
+}
