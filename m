From: "Arthur Noel" <arthur@ischium.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: make fzf-tmux self-contained
Date: Wed, 06 Dec 2023 15:50:06 +0000
Message-ID: <272497.patch.71f18f5ffb5b@nixpkgs.nixlore.dev>
In-Reply-To: <272497@nixpkgs.nixlore.dev>
References: <272497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272497/commits/71f18f5ffb5bf6a95fb9ca9c6ae13847a193926e
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf/package.nix b/pkgs/by-name/fz/fzf/package.nix
index db71f7c02d57..5497ea48998b 100644
--- a/pkgs/by-name/fz/fzf/package.nix
+++ b/pkgs/by-name/fz/fzf/package.nix
@@ -4,7 +4,12 @@
 , runtimeShell
 , installShellFiles
 , bc
+, bash
+, coreutils
+, gawk
+, gnused
 , ncurses
+, tmux
 , testers
 , fzf
 }:
@@ -28,7 +33,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = [ ncurses ];
+  buildInputs = [ bash ncurses ];
 
   ldflags = [
     "-s" "-w" "-X main.version=${version} -X main.revision=${src.rev}"
@@ -43,9 +48,22 @@ buildGoModule rec {
         exit 1
     fi
 
-    # fzf-tmux depends on bc
+    sed -i \
+      -e "s/fzf-tmux/FZF-TMUX/g" \
+      -e "s/ (requires tmux 3.2 or above)//" \
+      -e "s|fzf=.*|fzf=$out/bin/fzf|" \
+      -e "/fzf executable not found/d" \
+      bin/fzf-tmux
     substituteInPlace bin/fzf-tmux \
-      --replace-fail "bc" "${lib.getExe bc}"
+      --replace-fail awk ${lib.getExe gawk} \
+      --replace-fail bc ${lib.getExe bc} \
+      --replace-fail cat ${lib.getExe' coreutils "cat"} \
+      --replace-fail "cut " "${lib.getExe' coreutils "cut"} " \
+      --replace-fail mkfifo ${lib.getExe' coreutils "mkfifo"} \
+      --replace-fail "sed " "${lib.getExe gnused} " \
+      --replace-fail "tmux " "${lib.getExe tmux} " \
+      --replace-fail tput ${lib.getExe' ncurses "tput"}
+    sed -i "s/FZF-TMUX/fzf-tmux/g" bin/fzf-tmux
   '';
 
   postInstall = ''
