From: =?utf-8?q?Fausto_N=C3=BA=C3=B1ez_Alberro?= <fausto.nunez@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.extrakto unstable-2021...->unstable-2023-10-21
Date: Sat, 21 Oct 2023 20:50:35 +0000
Message-ID: <262607.patch.c7807b24ec54@nixpkgs.nixlore.dev>
In-Reply-To: <262607@nixpkgs.nixlore.dev>
References: <262607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262607/commits/c7807b24ec5465ddefed92e3587b1f7ceb39a1f0
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tmux plugin [extrakto](https://github.com/laktak/extrakto) added support for Wayland via `wl-copy`. This commit updates its version in nixpkgs to make use of that.

See PR where Wayland support was added:
https://github.com/laktak/extrakto/pull/87
---
 pkgs/misc/tmux-plugins/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 5705087ed6ae..0864fa6eafbb 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -216,19 +216,19 @@ in rec {
 
   extrakto = mkTmuxPlugin {
     pluginName = "extrakto";
-    version = "unstable-2021-04-04";
+    version = "unstable-2023-10-21";
     src = fetchFromGitHub {
       owner = "laktak";
       repo = "extrakto";
-      rev = "de8ac3e8a9fa887382649784ed8cae81f5757f77";
-      sha256 = "0mkp9r6mipdm7408w7ls1vfn6i3hj19nmir2bvfcp12b69zlzc47";
+      rev = "f69af5fb5e5ff6a4ae7e30ec91c7e15146ebdf07";
+      sha256 = "sha256-mAe2J81VVrWQKxG3rrAH6oIq47ZFfJtv8OzBiqrr6m8=";
     };
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postInstall = ''
-    for f in extrakto.sh open.sh tmux-extrakto.sh; do
+    for f in extrakto.sh open.sh; do
       wrapProgram $target/scripts/$f \
         --prefix PATH : ${with pkgs; lib.makeBinPath (
-        [ pkgs.fzf pkgs.python3 pkgs.xclip ]
+        [ pkgs.fzf pkgs.python3 pkgs.xclip pkgs.wl-copy ]
         )}
     done
 
