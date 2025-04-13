From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidapitester: init at 0.5
Date: Sun, 13 Apr 2025 19:34:58 +0000
Message-ID: <398429.patch.9746d9835bba@nixpkgs.nixlore.dev>
In-Reply-To: <398429@nixpkgs.nixlore.dev>
References: <398429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398429/commits/9746d9835bba48b7b5052b2945e62be562f7f6f9
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hidapitester/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/hi/hidapitester/package.nix

diff --git a/pkgs/by-name/hi/hidapitester/package.nix b/pkgs/by-name/hi/hidapitester/package.nix
new file mode 100644
index 000000000000..50ad7fc0d24d
--- /dev/null
+++ b/pkgs/by-name/hi/hidapitester/package.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  hidapi,
+  udev,
+  pkg-config,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hidapitester";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "todbot";
+    repo = "hidapitester";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OpLeKTouCB3efsXWJO0lZxUHxtDKeBY7OYk0HwC2NF4=";
+  };
+
+  postUnpack = ''
+    cp --no-preserve=mode -r ${hidapi.src} hidapi
+    export HIDAPI_DIR=$PWD/hidapi
+  '';
+
+  env.HIDAPITESTER_VERSION = finalAttrs.version;
+
+  buildInputs = [
+    udev
+    hidapi
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 hidapitester $out/bin/hidapitester
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Simple command-line program to test HIDAPI";
+    homepage = "https://github.com/todbot/hidapitester";
+    changelog = "https://github.com/todbot/hidapitester/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ lykos153 ];
+    license = lib.licenses.gpl3Only;
+    mainProgram = "hidapitester";
+  };
+})
