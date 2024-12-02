From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 02 Dec 2024 05:58:55 +0000
Message-ID: <354543.c2510645960@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2510645960
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I noticed that you used `environment.systemPackages` instead of `fonts.packages`, does that actually work / is that the recommended way to install fonts now?
>
> It isn't. I forgot that fonts are "installed" via the `fonts.packages` and not via `environment.systemPackages`... Sorry about that. Could you check the following please?
>
> ```
> fonts.packages = (builtins.filter builtins.isPath (builtins.attrValues pkgs.nerd-fonts));
> ```
>
> I agree that the requirement for `builtins.isPath` is not trivial and should be documented in the `throw` message.. Would you like to create a PR once you verify that works?

Doesn't seem to work:
```
nix-repl> :l <nixpkgs>
Added 22978 variables.

nix-repl> (builtins.filter builtins.isPath (builtins.attrValues nerd-fonts))
[ ]
```
