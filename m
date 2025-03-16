From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmaware: init at 2.4.1
Date: Sun, 16 Mar 2025 16:53:27 +0000
Message-ID: <390431.patch.deac75b41335@nixpkgs.nixlore.dev>
In-Reply-To: <390431@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431/commits/deac75b41335d186e7d5c4140a0e00f0784cf8bd
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmaware/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/vm/vmaware/package.nix

diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
new file mode 100644
index 000000000000..eba613cb0de0
--- /dev/null
+++ b/pkgs/by-name/vm/vmaware/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  dmidecode,
+  makeWrapper,
+  nix-update-script,
+}:
+
+let
+  isPlatformSupported = drv: builtins.elem stdenv.hostPlatform.system drv.meta.platforms;
+  runtimeDeps = builtins.filter isPlatformSupported [
+    dmidecode
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vmaware";
+  version = "2.4.1";
+  src = fetchFromGitHub {
+    owner = "kernelwernel";
+    repo = "VMAware";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MubqoAA+F0XO4dpkQcIR7rb+LfcuaWjf7xVkkF6juEA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    makeWrapper
+  ];
+
+  patchPhase = ''
+    runHook prePatch
+
+    substituteInPlace CMakeLists.txt --replace-fail "/usr/bin" "$out/bin"
+    substituteInPlace CMakeLists.txt --replace-fail "/usr/include" "$out/include"
+
+    runHook postPatch
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/vmaware \
+      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "VM detection library and tool";
+    homepage = "https://github.com/kernelwernel/VMAware";
+    changelog = "https://github.com/kernelwernel/VMAware/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl3
+      mit
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ners ];
+    mainProgram = "vmaware";
+  };
+})
