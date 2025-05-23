From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.fzf-fish: force load fishtape for the checkPhase
Date: Fri, 23 May 2025 13:02:19 +0000
Message-ID: <410155.patch.29bb517ce45e@nixpkgs.nixlore.dev>
In-Reply-To: <410155@nixpkgs.nixlore.dev>
References: <410155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410155/commits/29bb517ce45e5d0c0e2048d96bb31892a6408d1c
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fzf-fish.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/fzf-fish.nix b/pkgs/shells/fish/plugins/fzf-fish.nix
index 1bf3f640e309..6e9376d01a33 100644
--- a/pkgs/shells/fish/plugins/fzf-fish.nix
+++ b/pkgs/shells/fish/plugins/fzf-fish.nix
@@ -52,10 +52,15 @@ buildFishPlugin rec {
       rm tests/preview_file/custom_file_preview.fish
     ''
     + (
+      # Construct the command to be executed by fish
+      # This involves sourcing the fishtape.fish script and then running the fishtape function.
+      let
+        fishtapeCommand = "source ${fishtape_3}/share/fish/vendor_functions.d/fishtape.fish; fishtape";
+      in
       if stdenv.hostPlatform.isDarwin then
-        ''script /dev/null fish -c "fishtape tests/*/*.fish"''
+        ''script /dev/null fish -c "${fishtapeCommand} tests/*/*.fish"''
       else
-        ''script -c 'fish -c "fishtape tests/*/*.fish"' ''
+        ''script -c 'fish -c "${fishtapeCommand} tests/*/*.fish"' ''
     );
 
   meta = with lib; {
