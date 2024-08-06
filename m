From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] distrobox-tui: init at 0.1.0
Date: Tue, 06 Aug 2024 17:10:42 +0000
Message-ID: <332765.patch.77743bb232ee@nixpkgs.nixlore.dev>
In-Reply-To: <332765@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765/commits/77743bb232ee7315b475f2777796fd05c4b585fb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/di/distrobox-tui/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/di/distrobox-tui/package.nix

diff --git a/pkgs/by-name/di/distrobox-tui/package.nix b/pkgs/by-name/di/distrobox-tui/package.nix
new file mode 100644
index 000000000000..858bcea643f8
--- /dev/null
+++ b/pkgs/by-name/di/distrobox-tui/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "distrobox-tui";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "phanirithvij";
+    repo = "distrobox-tui";
+    rev = "v${version}";
+    hash = "sha256-J5stvhUNaU9YMczE56vC5bw2g67zsdVWiCi8k6KV/pU=";
+  };
+
+  vendorHash = "sha256-F7X3FBM/F0uPxbM3en0sk9a58O/meKnVsASgIlL7FCo=";
+
+  ldflags = [ "-s" ];
+
+  meta = with lib; {
+    description = "A TUI for DistroBox";
+    changelog = "https://github.com/phanirithvij/distrobox-tui/releases/tag/v${version}";
+    homepage = "https://github.com/phanirithvij/distrobox-tui";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ phanirithvij ];
+    mainProgram = "distrobox-tui";
+  };
+}
