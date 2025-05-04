From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] evil-helix: add updateScript
Date: Sun, 04 May 2025 18:58:43 +0000
Message-ID: <404186.patch.6077b78ec1dc@nixpkgs.nixlore.dev>
In-Reply-To: <404186@nixpkgs.nixlore.dev>
References: <404186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404186/commits/6077b78ec1dcdd652ffd4fdec7556fd0ebdbf37b
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-helix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
index baf6501a9f3d..8dfb0caa449e 100644
--- a/pkgs/by-name/ev/evil-helix/package.nix
+++ b/pkgs/by-name/ev/evil-helix/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   helix,
   installShellFiles,
+  nix-update-script,
   rustPlatform,
 }:
 
@@ -40,6 +41,8 @@ rustPlatform.buildRustPackage rec {
     cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Post-modern modal text editor, with vim keybindings";
     homepage = "https://github.com/usagi-flow/evil-helix";
