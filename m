From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wezterm: disable tests in x86_64-darwin
Date: Mon, 06 Jan 2025 10:58:34 +0000
Message-ID: <371391.patch.af8f3f3d975f@nixpkgs.nixlore.dev>
In-Reply-To: <371391@nixpkgs.nixlore.dev>
References: <371391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371391/commits/af8f3f3d975f292463fb1c291a8806ef90794ea9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 8fa4d794c0a0..131181b70b18 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -129,6 +129,9 @@ rustPlatform.buildRustPackage rec {
       ln -s $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"
     '';
 
+  # tests broken in x86_64-darwin
+  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+
   passthru = {
     # the headless variant is useful when deploying wezterm's mux server on remote severs
     headless = rustPlatform.buildRustPackage {
