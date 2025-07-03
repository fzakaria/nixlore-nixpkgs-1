From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-sysinfo: init at 0-unstable-2025-07-05
Date: Thu, 03 Jul 2025 10:53:15 +0000
Message-ID: <422047.patch.d3b1861acd8a@nixpkgs.nixlore.dev>
In-Reply-To: <422047@nixpkgs.nixlore.dev>
References: <422047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422047/commits/d3b1861acd8a69b946a96208e5218e43f5389ddf
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-applet-sysinfo/package.nix  | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
new file mode 100644
index 000000000000..c8aa0972d783
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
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
+  pname = "cosmic-ext-applet-sysinfo";
+  version = "0-unstable-2025-07-05";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "cosmic-ext-applet-sysinfo";
+    rev = "8559ba6604bfa7bdaaa53f8ea9a01ce6e6174194";
+    hash = "sha256-KF6j7OWz75BQtaa3z93Lq/msZpMt9ZYeKP4ThJKimDo=";
+  };
+
+  cargoHash = "sha256-oUw7oBOT1I/eBQuKuTQ4UWuksYWSyS6kd4fRGHC4ELY=";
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
+    description = "Simple system info applet for COSMIC";
+    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-sysinfo";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-applet-sysinfo";
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+  };
+}
