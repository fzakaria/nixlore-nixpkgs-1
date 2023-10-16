From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal install cd.iso can't be built with `nixpkgs.config.contentAddressedByDefault = true;`
Date: Mon, 16 Oct 2023 23:01:49 +0000
Message-ID: <261512.c1765400100@nixpkgs.nixlore.dev>
In-Reply-To: <261512@nixpkgs.nixlore.dev>
References: <261512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261512#issuecomment-1765400100
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/237259 Broke it

https://github.com/NixOS/nixpkgs/blob/f9ac2c657d28c9db12184904ef4febbacae33a4c/lib/types.nix#L497-L503

The match isn't working because

```
nix-repl> pkgs = import ./. { config = { contentAddressedByDefault = true; }; }

nix-repl> toString pkgs.busybox
"/083nm0nmzng04dzx05w8zbc4ha70674wc1slfbk09ng69a28fgg2"
```
