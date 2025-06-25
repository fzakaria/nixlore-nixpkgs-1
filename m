From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-audio: init at 3.4
Date: Wed, 25 Jun 2025 18:34:16 +0000
Message-ID: <419995.patch.ac83a0abaa73@nixpkgs.nixlore.dev>
In-Reply-To: <419995@nixpkgs.nixlore.dev>
References: <419995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419995/commits/ac83a0abaa733d766730a7d644ebbd6e6b680bb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b88bfbd84439bed62e451a0a8e6eb3cdb83e7345)
---
 pkgs/by-name/as/asahi-audio/package.nix | 78 +++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/as/asahi-audio/package.nix

diff --git a/pkgs/by-name/as/asahi-audio/package.nix b/pkgs/by-name/as/asahi-audio/package.nix
new file mode 100644
index 000000000000..88b923dba3b1
--- /dev/null
+++ b/pkgs/by-name/as/asahi-audio/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  lsp-plugins,
+  bankstown-lv2,
+  triforce-lv2,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "asahi-audio";
+  version = "3.4";
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "asahi-audio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7AuPkR/M1a4zB9+dJuOuv9uTp+kIqPlxVOXipsyGGz8=";
+  };
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "DATA_DIR=share"
+  ];
+
+  fixupPhase = ''
+    runHook preFixup
+
+    for config_file in $(find $out -type f -not -name '*.wav') ; do
+        substituteInPlace "$config_file" --replace-warn "/usr" "$out"
+    done
+
+    runHook postFixup
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    requiredLv2Packages = [
+      lsp-plugins
+      bankstown-lv2
+      triforce-lv2
+    ];
+  };
+
+  meta = {
+    description = "Linux userspace audio configuration for Apple Silicon Macs";
+    longDescription = ''
+      This package contains DSP configuration files for Apple Silicon
+      Macs supported by the Asahi Linux project. The goal is to make
+      the Asahi Linux audio experience better than macOS, and in doing
+      so demonstrate that desktop Linux audio can be made fit for
+      purpose with a little bit of effort.
+
+      Currently Supported Devices (speakers)
+        - MacBook Air (13-inch, M1, 2020)
+        - MacBook Air (13-inch, M2, 2022)
+        - MacBook Air (15-inch, M2, 2023)
+        - MacBook Pro (13-inch, M1/M2, 2020/2022)
+        - MacBook Pro (14-inch, M1/M2 Pro/Max, 2021/2023)
+        - MacBook Pro (16-inch, M1/M2 Pro/Max, 2021/2023)
+        - Mac mini (M1/M2/M2 Pro, 2020/2023)
+        - Mac Studio (M1/M2 Max/Ultra, 2022/2023)
+
+      Currently Supported Devices (microphones)
+        - MacBook Air (13-inch, M1, 2020)
+        - MacBook Air (13-inch, M2, 2022)
+        - MacBook Air (15-inch, M2, 2023)
+        - MacBook Pro (13-inch, M1/M2, 2020/2022)
+        - MacBook Pro (14-inch, M1/M2 Pro/Max, 2021/2023)
+        - MacBook Pro (16-inch, M1/M2 Pro/Max, 2021/2023)
+    '';
+    homepage = "https://github.com/AsahiLinux/asahi-audio";
+    changelog = "https://github.com/AsahiLinux/asahi-audio/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ normalcea ];
+    platforms = [ "aarch64-linux" ];
+  };
+})
