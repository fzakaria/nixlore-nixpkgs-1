From: "ndom91" <yo@ndo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tmux-plugins: reformat
Date: Fri, 15 Mar 2024 15:30:47 +0000
Message-ID: <296174.patch.23598472cfba@nixpkgs.nixlore.dev>
In-Reply-To: <296174@nixpkgs.nixlore.dev>
References: <296174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296174/commits/23598472cfba0cb5aa50c4f9680e15a39cdc9ca8
X-GitHub-Login: ndom91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index e40bc7593001..89ad9a13ce07 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1227,11 +1227,16 @@ in
 
       for f in tmux_window_name.tmux scripts/rename_session_windows.py; do
         wrapProgram $target/$f \
-          --prefix PATH : ${lib.makeBinPath [(pkgs.python3.withPackages (p: with p; [
-              libtmux
-              pip
-            ]))
-          ]}
+          --prefix PATH : ${
+            lib.makeBinPath [
+              (pkgs.python3.withPackages (
+                p: with p; [
+                  libtmux
+                  pip
+                ]
+              ))
+            ]
+          }
       done
     '';
     meta = with lib; {
