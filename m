From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: run upgrade_channels with sudo
Date: Sun, 13 Jul 2025 17:44:53 +0000
Message-ID: <424802.c3067190484@nixpkgs.nixlore.dev>
In-Reply-To: <424802@nixpkgs.nixlore.dev>
References: <424802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424802#issuecomment-3067190484
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me. But I'm not sure if this problem should be solved in this way. I see 3 possible solutions:
> 
>     1. Current, where `--upgrade` respects `--sudo`. But in cases when user will run `nixos-rebuild` without `--sudo` and not as root, it will silently upgrade `nixos` user channel. And This behavior is not obvious to the user, because, as I mentioned in issue, the manual says: _Update the root user's channel named ‘nixos’ before rebuilding the system_.
> 
>     2. Deprecate `--upgrade(-all)` options.
> 
>     3. When user pass `--upgrade(-all)` flag we check whether the user is root or the command is run with `--sudo` flag. If neither is true, we throw an error, like: _If you pass the `--upgrade` or `--upgrade-all` flag, you must also pass `--sudo` or run the command as root (e.g., with sudo)._

Let me expand this a little. I think the current channel upgrade code is messy and maybe it shouldn't exist, so I would like to actually do 2, but I also think deprecating this option will cause headaches for channel users, so 3 is probably the quickest solution, this is why I decided to implement it.
