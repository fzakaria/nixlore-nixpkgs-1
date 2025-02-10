From: "Levizor" <levizorri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyprland-workspaces-tui: 1.0.2 -> 1.1.0
Date: Mon, 10 Feb 2025 14:05:32 +0000
Message-ID: <380903.patch.d75b7ac90e64@nixpkgs.nixlore.dev>
In-Reply-To: <380903@nixpkgs.nixlore.dev>
References: <380903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380903/commits/d75b7ac90e6446609c84b3e7afb792b5aeb4d2e7
X-GitHub-Login: Levizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hy/hyprland-workspaces-tui/package.nix       | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
index 9c6a8cc07d53..0daa8b6c5722 100644
--- a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
+++ b/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix
@@ -4,21 +4,24 @@
   fetchFromGitHub,
   makeWrapper,
   hyprland-workspaces,
+  installShellFiles,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "hyprland-workspaces-tui";
-  version = "1.0.2";
+  version = "1.1.0";
   src = fetchFromGitHub {
     owner = "Levizor";
     repo = "hyprland-workspaces-tui";
     tag = version;
-    hash = "sha256-3QmqoyWmtC4ps8dtIWEoLjzdzKAXOujyz+GgOlo172Q=";
+    hash = "sha256-QMwiBQGAybdL8FaUil6tFzSFg4nN/9mGVoqiDFwGZec=";
   };
 
-  cargoHash = "sha256-0bADed6AUMx5UkJ3oqxthaKt94ocEn7xXsgaH0wOiNM=";
+  cargoHash = "sha256-CPlNCq6vowyeMlByeHmDr/6LwhB3jZYShraQ2cvtjgE=";
 
   nativeBuildInputs = [
     makeWrapper
+    installShellFiles
   ];
 
   buildInputs = [
@@ -28,8 +31,15 @@ rustPlatform.buildRustPackage rec {
   postFixup = ''
     wrapProgram $out/bin/hyprland-workspaces-tui \
       --set PATH ${hyprland-workspaces}/bin:$PATH
+
+    installShellCompletion --cmd hyprland-workspaces-tui \
+      --bash <($out/bin/hyprland-workspaces-tui --completions bash) \
+      --zsh <($out/bin/hyprland-workspaces-tui --completions zsh) \
+      --fish <($out/bin/hyprland-workspaces-tui --completions fish)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Terminal-based user interface (TUI) wrapper for the hyprland-workspaces CLI utility";
     homepage = "https://github.com/Levizor/hyprland-workspaces-tui";
