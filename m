From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-idle: init at 0-unstable-2024-03-11
Date: Tue, 18 Mar 2025 03:59:13 +0000
Message-ID: <390851.patch.b01c98086cf9@nixpkgs.nixlore.dev>
In-Reply-To: <390851@nixpkgs.nixlore.dev>
References: <390851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390851/commits/b01c98086cf9c0e5626d56edefc689c82483107b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-idle/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl-idle/package.nix

diff --git a/pkgs/by-name/wl/wl-idle/package.nix b/pkgs/by-name/wl/wl-idle/package.nix
new file mode 100644
index 000000000000..825640dff17b
--- /dev/null
+++ b/pkgs/by-name/wl/wl-idle/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "wl-idle";
+  version = "0-unstable-2024-03-11";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "suzumenobu2";
+    repo = "wl-idle";
+    rev = "e814f73a229fbb0a1e25b0d4d3947646365de104";
+    hash = "sha256-13EdEpCnvVrTuBJVIFxR6sbFWUELgX5nDbI6egeR/OA=";
+  };
+
+  cargoHash = "sha256-d5OviYSAW9HFsWzO2Z+XRXsrfOhCdZLwArQrXWiypNI=";
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
+
+  meta = {
+    description = "Simple idle daemon for wayland using the ext_idle_notify_v1 protocol";
+    homepage = "https://github.com/suzumenobu2/wl-idle";
+    license = lib.licenses.unfree; # Currently not licensed, all rights reserved
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "wl-idle";
+  };
+}
