From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sun, 28 Apr 2024 22:40:12 +0000
Message-ID: <292468.c2081683685@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081683685
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@inclyc
> > Too dependent on tooling.
> 
> No. A styling guide may just suggest something neutral like: "don't make your variable look through `with` env and bind to static names", to avoid [NixOS/nix#490](https://github.com/NixOS/nix/issues/490) .

i'm not sure how you think `with` scoping works, but named varaiables will always be given priority over those in `with`:

```console
$ nix-instantiate --eval --expr 'let a = "outer"; in with { a = "inner"; }; a'
```
