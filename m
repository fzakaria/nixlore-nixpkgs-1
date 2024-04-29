From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.go installation replaced with nixpkgs.texlivePackages.go
Date: Mon, 29 Apr 2024 23:47:36 +0000
Message-ID: <307739.c2083881571@nixpkgs.nixlore.dev>
In-Reply-To: <307739@nixpkgs.nixlore.dev>
References: <307739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307739#issuecomment-2083881571
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env` does not use attribute names by default. You'd need to use `-A` to do so.
This command would work instead:
```
nix-env -f '<nixpkgs>' --install -A go
```
Though, this sort of confusion is exactly why it's bad practice to use `nix-env`.
Upgrades are also simply **broken** with `nix-env`.
See [this writeup](https://web.archive.org/web/20240310235021/https://stop-using-nix-env.privatevoid.net/).

It's also bad practice to install development tooling in a profile;
I _**strongly**_ suggest using dev shells instead, either via [`nix-shell -p`](https://nix.dev/tutorials/first-steps/ad-hoc-shell-environments#ad-hoc-envs) or by creating a [`mkShell` expression](https://nix.dev/tutorials/first-steps/declarative-shell.html).
