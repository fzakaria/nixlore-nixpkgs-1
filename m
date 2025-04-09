From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desktoppr: init at 0.5
Date: Wed, 09 Apr 2025 05:03:34 +0000
Message-ID: <397284.patch.c14fae8ce3cc@nixpkgs.nixlore.dev>
In-Reply-To: <397284@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284/commits/c14fae8ce3cc61d1286f8f4f6191d8068d18bc2c
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desktoppr/package.nix | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/de/desktoppr/package.nix

diff --git a/pkgs/by-name/de/desktoppr/package.nix b/pkgs/by-name/de/desktoppr/package.nix
new file mode 100644
index 000000000000..408141c2e664
--- /dev/null
+++ b/pkgs/by-name/de/desktoppr/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  swift,
+  swiftpm,
+  versionCheckHook,
+  lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "desktoppr";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "scriptingosx";
+    repo = "desktoppr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eEVcYSa1ntyX/Wdj4HUyXyXIrK+T11Thg23ntNoIgH0=";
+  };
+
+  patches = [
+    # Update version in the code from 0.5b (beta) to 0.5 (release)
+    (fetchpatch {
+      url = "https://github.com/scriptingosx/desktoppr/commit/419363c28c99eb0f391bf231813af5e507c35573.patch";
+      hash = "sha256-7A3hsXO0hZYlZMrX1U0zC2vy59M9H5OZebEbPY8E9fA=";
+      includes = [ "desktoppr/main.swift" ];
+    })
+    # Adds support for building with swiftpm
+    (fetchpatch {
+      url = "https://github.com/scriptingosx/desktoppr/commit/eaf08da7cdd5fe9aa656516b3a5a0a9ac9969e72.patch";
+      hash = "sha256-8sAUNnTGqQ2UHIFUPwTP0dd3QKgI0HfOrG0HzcIStMM=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 "$(swiftpmBinPath)/desktoppr" -t "$out/bin"
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Simple command line tool to read and set the desktop picture/wallpaper";
+    homepage = "https://github.com/scriptingosx/desktoppr";
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ andre4ik3 ];
+    mainProgram = "desktoppr";
+  };
+})
