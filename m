From: "Marco Bulgarini" <marco.bulgarini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: fix app bundle on darwin
Date: Tue, 24 Jun 2025 04:20:41 +0000
Message-ID: <419449.patch.c50af17f7852@nixpkgs.nixlore.dev>
In-Reply-To: <419449@nixpkgs.nixlore.dev>
References: <419449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419449/commits/c50af17f7852ce82d8d3984d659ce34820e1fed8
X-GitHub-Login: blacksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marco Bulgarini <marco.bulgarini@gmail.com>

Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
---
 pkgs/by-name/we/wezterm/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 118a02e2c6b8..22d85651a88e 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -119,7 +119,12 @@ rustPlatform.buildRustPackage rec {
       cp -r assets/macos/WezTerm.app "$OUT_APP"
       rm $OUT_APP/*.dylib
       cp -r assets/shell-integration/* "$OUT_APP"
-      ln -s $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"
+      # https://github.com/wezterm/wezterm/pull/6886
+      # macOS will only recognize our application bundle
+      # if the binaries are inside of it. Move them there
+      # and create symbolic links for them in bin/.
+      mv $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"
+      ln -s "$OUT_APP"/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$out/bin"
     '';
 
   passthru = {
