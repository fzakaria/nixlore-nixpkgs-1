From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: fix `optional-dependencies.all` eval
Date: Sat, 19 Apr 2025 19:03:19 +0000
Message-ID: <399997.c2816828277@nixpkgs.nixlore.dev>
In-Reply-To: <399997@nixpkgs.nixlore.dev>
References: <399997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399997#issuecomment-2816828277
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the testing. Honestly, I would go with `lib.fix` and explicitly declare `all` (without using `attrValues`:
> 
> ```nix
> optional-dependencies = lib.fix (self: {
>   all = self.foo ++ self.bar ++ self.baz;
>   foo = { ... };
>   bar = { ... };
>   baz = { ... };
> });
> ```

Converted to explicit list.
