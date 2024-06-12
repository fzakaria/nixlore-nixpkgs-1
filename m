From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] voicevox-core: init at 0.15.4
Date: Wed, 12 Jun 2024 22:28:01 +0000
Message-ID: <319403.patch.534c3e67c1f8@nixpkgs.nixlore.dev>
In-Reply-To: <319403@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403/commits/534c3e67c1f875b48a172b26b24997c22c009017
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voicevox-core/package.nix | 74 +++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/vo/voicevox-core/package.nix

diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
new file mode 100644
index 000000000000..0283b9cbfb4c
--- /dev/null
+++ b/pkgs/by-name/vo/voicevox-core/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+}:
+
+let
+  platformInfoTable = {
+    "x86_64-linux" = {
+      id = "linux-x64";
+      hash = "sha256-/PD5e0bWgnIsIrvyOypoJw30VkgbOFWV1NJpPS2G0WM=";
+    };
+    "aarch64-linux" = {
+      id = "linux-arm64";
+      hash = "sha256-zfiorXZyIISZPXPwmcdYeHceDmQXkUhsvTkNZScg648=";
+    };
+    "x86_64-darwin" = {
+      id = "osx-x64";
+      hash = "sha256-cdNdV1fVPkz6B7vtKZiPsLQGqnIiDtYa9KTcwSkjdJg=";
+    };
+    "aarch64-darwin" = {
+      id = "osx-arm64";
+      hash = "sha256-Z1dq2t/HBQulbPF23ZCihOrcZHMpTXEQ6yXKORZaFPk=";
+    };
+  };
+
+  platformInfo =
+    platformInfoTable.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "voicevox-core";
+  version = "0.15.4";
+
+  # Note: Only the prebuilt binaries are able to decrypt the encrypted voice models
+  src = fetchzip {
+    url = "https://github.com/VOICEVOX/voicevox_core/releases/download/${finalAttrs.version}/voicevox_core-${platformInfo.id}-cpu-${finalAttrs.version}.zip";
+    inherit (platformInfo) hash;
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 libonnxruntime.* libvoicevox_core.* -t $out/lib
+    install -Dm644 model/* -t $out/lib/model
+    install -Dm644 *.h -t $out/include
+    install -Dm644 README.txt -t $out/share/doc/voicevox-core
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/VOICEVOX/voicevox_core/releases/tag/${finalAttrs.version}";
+    description = "Core library for the VOICEVOX speech synthesis software";
+    homepage = "https://github.com/VOICEVOX/voicevox_core";
+    license = with lib.licenses; [
+      mit
+      ({
+        name = "VOICEVOX Core Library Terms of Use";
+        url = "https://github.com/VOICEVOX/voicevox_resource/blob/main/core/README.md";
+        free = false;
+        redistributable = true;
+      })
+    ];
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.attrNames platformInfoTable;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
