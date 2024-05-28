From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Build standard terminfo dirs into static ncurses
Date: Tue, 28 May 2024 04:51:27 +0000
Message-ID: <311411.c2134340753@nixpkgs.nixlore.dev>
In-Reply-To: <311411@nixpkgs.nixlore.dev>
References: <311411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311411#issuecomment-2134340753
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar you can check here: [NorfairKing/smos@`8c7f97b`/nix/overlay.nix#L54](https://github.com/NorfairKing/smos/blob/8c7f97b3aba304e6d0ac6d36493f9c22600a4572/nix/overlay.nix#L54) and also the terminfo section here: [cs-syd.eu/posts/2024-04-20-static-linking-haskell-nix](https://cs-syd.eu/posts/2024-04-20-static-linking-haskell-nix)

It's a bit hard for me to dive into the context there, but I'm taking from here that basically the issue with the `terminfo` dirs is reproducible with (if you are inside a Nixpkgs branch):

```
nix build -L --impure --expr 'with (builtins.getFlake "'$PWD'").legacyPackages.${builtins.currentSystem}; ncurses.override {enableStatic = true;}'
```

I asked that because I wanted to claim that if you'd run instead:

```
nix build -L --impure --expr 'with (builtins.getFlake "'$PWD'").legacyPackages.${builtins.currentSystem}; pkgsStatic.pkgsMusl.ncurses'
```

You'd get the package you are interested in, without the `terminfo` dirs issue.

This case makes me think that in general we shouldn't add `enableStatic` arguments to packages, but instruct people to use `pkgsStatic.${pkg}`, because they really mean the same.

> This PR has already been approved. I just need someone to press merge, and I don't know what anyone is waiting for .. ? This process could use some transparency :(

I might merge it, I just want to make sure that my observations are correct. I'm sorry for you were waiting so long. Your PR is not trivial although it seems simple, which makes people afraid to break packages due to it. I'm opening a discourse thread about this issue in general.

I'm sorry I wasn't transparent in my intentions [when I commented here for the first time](https://github.com/NixOS/nixpkgs/pull/311411#issuecomment-2132185481), I hope now that my concerns are clear.
