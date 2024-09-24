From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wezterm: sort passthru
Date: Tue, 24 Sep 2024 22:15:02 +0000
Message-ID: <344317.patch.03aa7e6efeff@nixpkgs.nixlore.dev>
In-Reply-To: <344317@nixpkgs.nixlore.dev>
References: <344317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344317/commits/03aa7e6efeffa6dd4c4db530d8bd57c29186e747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/wezterm/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 4f710d61c20a..2fb094420407 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -123,18 +123,18 @@ rustPlatform.buildRustPackage rec {
   '';
 
   passthru = {
+    terminfo = runCommand "wezterm-terminfo" {
+      nativeBuildInputs = [ ncurses ];
+    } ''
+      mkdir -p $out/share/terminfo $out/nix-support
+      tic -x -o $out/share/terminfo ${src}/termwiz/data/wezterm.terminfo
+    '';
+
     tests = {
       all-terminfo = nixosTests.allTerminfo;
       # the test is commented out in nixos/tests/terminal-emulators.nix
       #terminal-emulators = nixosTests.terminal-emulators.wezterm;
     };
-    terminfo = runCommand "wezterm-terminfo"
-      {
-        nativeBuildInputs = [ ncurses ];
-      } ''
-      mkdir -p $out/share/terminfo $out/nix-support
-      tic -x -o $out/share/terminfo ${src}/termwiz/data/wezterm.terminfo
-    '';
   };
 
   meta = with lib; {
