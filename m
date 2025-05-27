From: "Adam Bisinella" <adam.bisinella@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waybar-module-pomodoro: init at 0.2.1
Date: Tue, 27 May 2025 18:13:50 +0000
Message-ID: <411485.patch.ab017c4d85dd@nixpkgs.nixlore.dev>
In-Reply-To: <411485@nixpkgs.nixlore.dev>
References: <411485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411485/commits/ab017c4d85ddf189bd17889a2c00c84d92c314f3
X-GitHub-Login: zencraftr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 .../wa/waybar-module-pomodoro/package.nix     | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/wa/waybar-module-pomodoro/package.nix

diff --git a/pkgs/by-name/wa/waybar-module-pomodoro/package.nix b/pkgs/by-name/wa/waybar-module-pomodoro/package.nix
new file mode 100644
index 000000000000..2af3e21682da
--- /dev/null
+++ b/pkgs/by-name/wa/waybar-module-pomodoro/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "waybar-module-pomodoro";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "Andeskjerf";
+    repo = "waybar-module-pomodoro";
+    rev = "3d42cbd69edce0b82ff79d64e1981328f2e86842";
+    hash = "sha256-BF7JqDIVDLX66VE/yKmb758rXnfb1rv/4hwzf3i0v5g=";
+  };
+
+  cargoHash = "sha256-N1xuKml9cRDix0SOVBKJydTN35EKk+ohnXhInsMG3HY=";
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Pomodoro timer intended for Waybar";
+    homepage = "https://github.com/Andeskjerf/waybar-module-pomodoro";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      zencrab
+    ];
+    mainProgram = "waybar-module-pomodoro";
+  };
+}
