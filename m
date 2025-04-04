From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 20:11:50 +0000
Message-ID: <395991.c2779647491@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2779647491
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just to avoid breaking changes where people were relying on the program not working correctly.

I don't see a "wrap with config" wrapper _ignoring_ system config so that _only_ the wrapped config is used as "not working correctly".

Users who wrap a program with their own custom config typically expect that to be the _only_ config that the program will read; therefore it is usually assumed that config in `/etc`, `XDG_CONFIG_HOME`, and `XDG_CONFIG_DIRS` will be ignored.

> What it does do is make it easier to use pkgs.neovim as if it were pkgs.neovimUnwrapped.

Perhaps the issue here is that the same wrapper is used both for wrapping neovim with a custom config _and_ for the usual un-configured `pkgs.neovim` package?
