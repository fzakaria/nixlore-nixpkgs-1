From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: add module changes and port tests from nixos-rebuild
Date: Tue, 10 Dec 2024 19:48:09 +0000
Message-ID: <363922.c2532720531@nixpkgs.nixlore.dev>
In-Reply-To: <363922@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922#issuecomment-2532720531
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any specific reason for this error, instead of ignoring the --target-host flag like the bash implementation did?

The reason is because the user can be expected for `repl --target-host` to mean something, e.g.: open a `repl` for the target host, but instead the flag is silently ignored that it is bad.

>  I'd rather not have to figure out the actual subcommand that I'm running to know whether I should or should not append the --target-host flag.

This is what I would recommend. You're kind depending in implementation details of `nixos-rebuild` too, that could change at any moment.
