From: "Levizor" <levizorri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hyprland-workspaces-tui: init at 1.0.2
Date: Mon, 10 Feb 2025 14:05:31 +0000
Message-ID: <380903.patch.587f71811776@nixpkgs.nixlore.dev>
In-Reply-To: <380903@nixpkgs.nixlore.dev>
References: <380903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380903/commits/587f718117768fd7bb95f0ab2ed378f1d6af0997
X-GitHub-Login: Levizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>

Update pkgs/by-name/hy/hyprland-workspaces-tui/package.nix

Co-authored-by: Donovan Glover <donovan@dglover.co>

change hash
---
 .../hy/hyprland-workspaces-tui/package.nix    | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprland-workspaces-tui/package.nix

diff --git a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
new file mode 100644
index 000000000000..9c6a8cc07d53
--- /dev/null
+++ b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  hyprland-workspaces,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "hyprland-workspaces-tui";
+  version = "1.0.2";
+  src = fetchFromGitHub {
+    owner = "Levizor";
+    repo = "hyprland-workspaces-tui";
+    tag = version;
+    hash = "sha256-3QmqoyWmtC4ps8dtIWEoLjzdzKAXOujyz+GgOlo172Q=";
+  };
+
+  cargoHash = "sha256-0bADed6AUMx5UkJ3oqxthaKt94ocEn7xXsgaH0wOiNM=";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    hyprland-workspaces
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/hyprland-workspaces-tui \
+      --set PATH ${hyprland-workspaces}/bin:$PATH
+  '';
+
+  meta = {
+    description = "Terminal-based user interface (TUI) wrapper for the hyprland-workspaces CLI utility";
+    homepage = "https://github.com/Levizor/hyprland-workspaces-tui";
+    license = lib.licenses.mit;
+    mainProgram = "hyprland-workspaces-tui";
+    maintainers = with lib.maintainers; [ Levizor ];
+  };
+}
