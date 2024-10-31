From: "Brieuc Dubois" <git@bhasher.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprsome: init at 0.1.12
Date: Thu, 31 Oct 2024 18:11:25 +0000
Message-ID: <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
In-Reply-To: <352677@nixpkgs.nixlore.dev>
References: <352677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352677/commits/e101d57e4448f3f3fbaee8fac8bfb3a6f33daadb
X-GitHub-Login: BhasherBEL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprsome/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprsome/package.nix

diff --git a/pkgs/by-name/hy/hyprsome/package.nix b/pkgs/by-name/hy/hyprsome/package.nix
new file mode 100644
index 000000000000..a7bf15ee4f3b
--- /dev/null
+++ b/pkgs/by-name/hy/hyprsome/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "hyprsome";
+  version = "0.1.12-unstable-2024-05-20";
+
+  src = fetchFromGitHub {
+    owner = "sopa0";
+    repo = "hyprsome";
+    rev = "985e1a3b03b5118c98c03983f60ea9f74775858c";
+    hash = "sha256-JiOV9c23yOhaVW2NHgs8rjM8l9qt181Tigf5sCnPep8=";
+  };
+
+  cargoHash = "sha256-Jqx77/PDWEJ+NPJN2R6n4w9nVPXQoHeuVfYKUB3i9Lg=";
+
+  meta = {
+    description = "Awesome-like workspaces for Hyprland";
+    homepage = "https://github.com/sopa0/hyprsome";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bhasherbel ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprsome";
+  };
+}
