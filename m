From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: expose individual shell plugins in $out/share
Date: Wed, 10 Apr 2024 15:41:18 +0000
Message-ID: <303145.patch.395bf8dc3385@nixpkgs.nixlore.dev>
In-Reply-To: <303145@nixpkgs.nixlore.dev>
References: <303145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303145/commits/395bf8dc3385cfd46ea599f58fec3e5077a5e1f6
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the fzf readme:

> Note
>
> --bash, --zsh, and --fish options are only available in fzf 0.48.0 or
> later. If you have an older version of fzf, or want finer control, you can
> source individual script files in the /shell directory. The location of the
> files may vary depending on the package manager you use. Please refer to the
> package documentation for more information. (e.g. apt show fzf)
---
 pkgs/tools/misc/fzf/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 94ec13ead9e4..94756c254600 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -49,6 +49,10 @@ buildGoModule rec {
 
   postInstall = ''
     install bin/fzf-tmux $out/bin
+    # Individual shell files for those who want to load specific plugins (see
+    # fzf installation instructions in their README)
+    mkdir -p $out/share
+    cp -r shell $out/share/shell
 
     installManPage man/man1/fzf.1 man/man1/fzf-tmux.1
 
