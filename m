From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-alertmanager-receiver: init at 2025.2.19
Date: Mon, 24 Feb 2025 10:47:13 +0000
Message-ID: <384733.patch.c2f68286846a@nixpkgs.nixlore.dev>
In-Reply-To: <384733@nixpkgs.nixlore.dev>
References: <384733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384733/commits/c2f68286846a8d2fabb61055a5f3f189c389f315
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 166152526e86816d1fc898a8ecfbdecc54871243)
---
 .../matrix-alertmanager-receiver/package.nix  | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix

diff --git a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
new file mode 100644
index 000000000000..64ab8f0e2c99
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  go_1_24,
+  pkg-config,
+  nix-update-script,
+}:
+
+buildGoModule.override { go = go_1_24; } rec {
+  pname = "matrix-alertmanager-receiver";
+  version = "2025.2.19";
+
+  src = fetchFromGitHub {
+    owner = "metio";
+    repo = "matrix-alertmanager-receiver";
+    tag = version;
+    hash = "sha256-mzWxAR82tD5zbviAjRFyBLZSpaETti85kzolWRmhx1o=";
+  };
+
+  vendorHash = "sha256-lRZGnkcdQtU9ecM6ezm97YtMzC/65yEgzJ99iKWY4QY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Alertmanager client that forwards alerts to a Matrix room";
+    homepage = "https://github.com/metio/matrix-alertmanager-receiver";
+    changelog = "https://github.com/metio/matrix-alertmanager-receiver/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "matrix-alertmanager-receiver";
+  };
+}
