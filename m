From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sun, 25 Feb 2024 15:54:16 +0000
Message-ID: <283123.c1962981962@nixpkgs.nixlore.dev>
In-Reply-To: <283123@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#issuecomment-1962981962
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The changes need an entry in the changelog for 24.05 (under breaking changes), describing what's changed and what existing users of Ada in nixpkgs need to consider.

I've added an entry in the changelog in a own commit. Is this enough or should it be longer

> * To make the transition a bit easier, add aliases to `pkgs/top-level/aliases.nix` for backwards compatibility for external users (these aliases can't be used in nixpkgs). They'll be automatically removed after a grace period.

Done

>
>   * spark2014 (probably with a `throw` that says that it has been removed?)

spark2014 is just renamed. I've added an alias.
gnatprove (spark2014) and gprbuild are still visible in the top-level scope. Therefore I've not added an alias to gnatPackages.<pname>
