From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: add module changes and port tests from nixos-rebuild
Date: Tue, 10 Dec 2024 23:24:43 +0000
Message-ID: <363922.c2533207249@nixpkgs.nixlore.dev>
In-Reply-To: <363922@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922#issuecomment-2533207249
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any specific reason for this error, instead of ignoring the --target-host flag like the bash implementation did? I'd rather not have to figure out the actual subcommand that I'm running to know whether I should or should not append the --target-host flag.

Ok, I did some further testing here. It not only is bad for user experience, I kind few like `repl --target-host <host>` does some non-sense (both in `nixos-rebuild` and `nixos-rebuild-ng`). The flag is not actually ignored, it is used to get the hostname from the `--target-host` (for Flake configurations), and will use this to open whatever configuration locally matches that remote hostname.

It may be argued that this actually makes sense, but to me it looks like it just works this way by accident. So for now I think I prefer to error this combination, if we ever come back to ignore `--target-host` or `--build-host` in commands that don't use it, I think we actually need to ignore the flag.
