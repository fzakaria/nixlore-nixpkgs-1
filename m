From: "ndom91" <ndom91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tmuxPlugins.tmux-window-name: init at unstable
Date: Sat, 16 Mar 2024 11:50:00 +0000
Message-ID: <296174.c2001961878@nixpkgs.nixlore.dev>
In-Reply-To: <296174@nixpkgs.nixlore.dev>
References: <296174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296174#issuecomment-2001961878
X-GitHub-Login: ndom91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah so it looks like some of the changes were cached / not reapplied correctly. After a reboot it looks like the current bottom 2 `sed` commands in the `postIntsall` step (for `substitute_sets` and `dir_programs`) aren't workign as expected.

That means the following two settings are still required in the users tmux config:
```tmux
set -g @tmux_window_name_substitute_sets "[('/home/${config.home.username}/.nix-profile/bin/(.+) --.*', '\\g<1>')]"
set -g @tmux_window_name_dir_programs "['nvim', 'vim', 'vi', 'git', '/home/${config.home.username}/.nix-profile/bin/nvim']"
```
Should I add merge these into the user's `programs.tmux.extraConfig`? That's done with `lib.mkMerge`, right?
