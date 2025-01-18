From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nb: `nb shell` doesn't work (uses normal bash but should be using interactive bash?)
Date: Sat, 18 Jan 2025 13:23:37 +0000
Message-ID: <374606.c2599717082@nixpkgs.nixlore.dev>
In-Reply-To: <374606@nixpkgs.nixlore.dev>
References: <374606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374606#issuecomment-2599717082
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no such thing as "non-interactive Bash." Bash can be run in non-interactive mode but the interpreter for the `nb` script has nothing to do with the `nb shell` subcommand.

I'm not sure why the arrow keys don't work, best bet is reporting this problem upstream.

When testing this I ran into another problem where the nix-shell prompt was shown but no characters got echoed to the display except for ^C. Running `pkill nb` from another tmux pane then crashed my entire session. So there's definitely something wacky going on.
