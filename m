From: "Levizor" <levizorri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprland-workspaces-tui: init at 1.0.2
Date: Mon, 03 Feb 2025 17:30:54 +0000
Message-ID: <379141.patch.9de20808ad57@nixpkgs.nixlore.dev>
In-Reply-To: <379141@nixpkgs.nixlore.dev>
References: <379141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379141/commits/9de20808ad57d5887268e235884dd95cbf58b750
X-GitHub-Login: Levizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hy/hyprland-workspaces-tui/package.nix    | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprland-workspaces-tui/package.nix

diff --git a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
new file mode 100644
index 000000000000..7b90e5d252d8
--- /dev/null
+++ b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  hyprland-workspaces,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "hyprland-workspaces-tui";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Levizor";
+    repo = "hyprland-workspaces-tui";
+    tag = version;
+    hash = "sha256-3QmqoyWmtC4ps8dtIWEoLjzdzKAXOujyz+GgOlo172Q=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-VjYLqRXJhR8MZD+qcwqgw36Xh0RafJeAnuHzO+pab4s=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ hyprland-workspaces ];
+
+  postFixup = ''
+    wrapProgram $out/bin/hyprland-workspaces-tui \
+      --suffix PATH : ${lib.makeBinPath [ hyprland-workspaces ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-based user interface (TUI) wrapper for the hyprland-workspaces CLI utility";
+    homepage = "https://github.com/Levizor/hyprland-workspaces-tui";
+    license = lib.licenses.mit;
+    mainProgram = "hyprland-workspaces-tui";
+    maintainers = with lib.maintainers; [ Levizor ];
+    platforms = lib.platforms.linux;
+  };
+}
