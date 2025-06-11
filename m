From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic: if `$NIX_BUILD_SHELL` is not bash, setup failed by shopt
Date: Wed, 11 Jun 2025 03:42:59 +0000
Message-ID: <415487.c2961152100@nixpkgs.nixlore.dev>
In-Reply-To: <415487@nixpkgs.nixlore.dev>
References: <415487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415487#issuecomment-2961152100
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a bug, I see.
My apologies.

Since I already use direnv with flakes for development, I don't need to run `nix-shell` or `nix develop` in projects I manage, so I haven't encountered this issue.

However, I often need to quickly fix bugs in other people's open source projects, and when those projects don't use flakes or direnv, I wanted to use zsh without any configuration or options when using `nix-shell`, so I tried setting `NIX_BUILD_SHELL`.

My expected behavior was that zsh would be used when running `nix-shell` interactively, while the system bash would be used as-is for internal operations.

For now, I'll manually specify zsh when fixing other people's open source projects.
It's something that could be solved by setting up a shell alias anyway.

But what's the purpose of `NIX_BUILD_SHELL` as an environment variable if setting it breaks things in most cases?
It seems like a source of confusion, and it might be better to remove this configuration option via environment variable.

Well, that discussion would probably belong in the nix package manager issues rather than nixpkgs.

This time, I opened an issue in nixpkgs because I determined that nixpkgs was using `NIX_BUILD_SHELL` where it should be launching scripts with the default bash.
