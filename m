From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 01:19:14 +0000
Message-ID: <315149.c2134196906@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134196906
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. https://github.com/NixOS/nixpkgs/pull/244332 changes it from `fonts.fonts` to `fonts.packages` , which broken the semantics that it's not packages at all.
2. It is mainly used as an rvalue in https://github.com/NixOS/nixpkgs/blob/fb460e0ba0054cd73258bddb2af9e6e6d111bee6/nixos/modules/config/fonts/fontconfig.nix#L54 , which do actually accept a path whatever it contains.

> Better fixes than my last proposal are to filter out non-package elements of fonts.packages or wrap them in packages. I think the former is good enough to be a default value and keeps the module simple.

I don't know whether there is user really add a path that contains CJK fonts to `fonts.packages`, and expecting that Steam to work out-of-box.

> Another direction is to change the type of fonts.packages to types.listOf types.package. This is a breaking change and needs more effect.

I'd better to rename it back to sth. like `fonts.directories` with type `listOf path`

Whatever, the most important thing now is to fix the broken evalution, then we could discuss how to solve the semantic inconsistency problem.

I would prefer to change `steam.*Packages` 's type to `listOf path`, or symlinkJoin all pathes in `fonts.packages` into a package.
