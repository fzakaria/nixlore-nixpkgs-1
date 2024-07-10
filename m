From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Wed, 10 Jul 2024 13:34:20 +0000
Message-ID: <325562.c2220526733@nixpkgs.nixlore.dev>
In-Reply-To: <325562@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#issuecomment-2220526733
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think separating packages by platform or installation method, i.e. from source or pre-built binary is heading into the right direction, yet there are several things that don't feel right to me about this as it is currently.
> 
>     1. I find that a `-bin` or `-src` suffix makes discovering the package harder than it needs to be.

The idea is to write something like

```nix
pcsx2 = if stdenv.isDarwin then pcsx2-bin else pcsx2-src;
```

> 
>     2. The `-bin` or `-src` suffix in this PR seem to be bound to the platform that the package is being installed on. 

Not exactly. The `-bin` is bound to the platform by its own nature, but `-src` is bound because we didn't figure out how to  build it for both.

> What if in the future nixpkgs would like to offer a upstream-built binary for linux of pcsx2?

In Nixpkgs we prefer source-based builds. The upstream binary package would be rejected.
Indeed we are only including the MacOS binary package because we didn't figure how to build it from sources yet.

The only exception I can imagine is when the binary package has some closed-source extras that are not included by default on the sources.

> I don't think I properly understand what you mean by "green-alias", @AndersonTorres, could you provide more context and an example, please?

By design, aliases put in `pkgs/top-level/aliases.nix` are rejected by OfBorg, in the following sense:  using `pkgconfig`  in your code is fine, but when uploading it to Nixpkgs, ofBorg selectively ignores `aliases.nix` and do not recognize `pkgconfig` as an alias for `pkg-config`.

A "green alias" would be one put in all-packages.nix.
