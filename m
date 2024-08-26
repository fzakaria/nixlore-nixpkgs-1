From: "WilliamHsieh" <WilliamHsieh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-fingers: 2.1.1 -> 2.2.2
Date: Mon, 26 Aug 2024 11:35:36 +0000
Message-ID: <336863.rc1731112629@nixpkgs.nixlore.dev>
In-Reply-To: <336863.patch.c9c7974117d1@nixpkgs.nixlore.dev>
References: <336863@nixpkgs.nixlore.dev> <336863.patch.c9c7974117d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336863#discussion_r1731112629
X-GitHub-Login: WilliamHsieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-fingers/fix.patch b/pkgs/misc/tmux-plugins/tmux-fingers/fix.patch
> @@ -0,0 +1,17 @@
> [...]
> + CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
> + 
> +-if command -v "tmux-fingers" &>/dev/null; then
> +-  FINGERS_BINARY="tmux-fingers"
> +-elif [[ -f "$CURRENT_DIR/bin/tmux-fingers" ]]; then
> +-  FINGERS_BINARY="$CURRENT_DIR/bin/tmux-fingers"
> +-fi
> ++FINGERS_BINARY="@tmuxFingersDir@/tmux-fingers"

Since you're patching on the tmux script, I believe you could simplify it by trimming the whole file down to just `tmux run ${fingers}/bin/tmux-fingers load-config`. 
The install wizard isn’t really necessary for nix users anyway.
