From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/git: use programs.bash.interactiveShellInit for Bash-specific prompt
Date: Sun, 01 Dec 2024 04:54:01 +0000
Message-ID: <360663.patch.a0ea6246172c@nixpkgs.nixlore.dev>
In-Reply-To: <360663@nixpkgs.nixlore.dev>
References: <360663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360663/commits/a0ea6246172c4b16d1c8a98e79e0eecc5ac091fb
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For options like environment.interactiveShellInit, we should not
assume a Bash-like shell is always present. Since this is
specific to Bash, include it in
`programs.bash.interactiveShellInit` instead.
---
 nixos/modules/programs/git.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index e4f6ce937f04..ae32276770cc 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -83,7 +83,7 @@ in
       };
     })
     (lib.mkIf (cfg.enable && cfg.prompt.enable) {
-      environment.interactiveShellInit = ''
+      programs.bash.interactiveShellInit = ''
         source ${cfg.package}/share/bash-completion/completions/git-prompt.sh
       '';
     })
