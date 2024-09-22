From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add upgrade guide for bumping nix versions
Date: Sun, 22 Sep 2024 16:10:13 +0000
Message-ID: <343731.rc1770586329@nixpkgs.nixlore.dev>
In-Reply-To: <343731.rc1770584467@nixpkgs.nixlore.dev>
References: <343731@nixpkgs.nixlore.dev> <343731.rc1770584467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343731#discussion_r1770586329
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/README.md b/pkgs/tools/package-management/nix/README.md
> @@ -0,0 +1,34 @@
> [...]
> +
> +To build all dependent packages, use:
> +
> +```
> +nix-review pr <your-pull-request>
> +```
> +
> +And to build all important NixOS tests, run:

I would say that any important tests should be included in passthru tests instead listing more tests here. This was the problem when I took over nix maintenance and suddenly a test called `misc.nix` was crucial but not very obvious.
