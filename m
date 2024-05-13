From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: use full path in EDITOR environment variable
Date: Mon, 13 May 2024 13:41:01 +0000
Message-ID: <311157.c2107612151@nixpkgs.nixlore.dev>
In-Reply-To: <311157@nixpkgs.nixlore.dev>
References: <311157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311157#issuecomment-2107612151
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I run nix-shell -p emacs -I nixpkgs=..., I'd expect any command using $EDITOR to use the emacs from the Nix shell

This is a valid argument for other editors such as `vim`.

But it is not valid in this case because `EDITOR=emacseditor` is a wrapper for `emacsclient` which talks to an Emacs daemon.  If you use `emacsclient` in that `nix-shell` environment, talking to **the** Emacs daemon is a reasonable behaviour.
