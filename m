From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.withPackages: use mkDerivation (finalAttrs: { ... }) instead of buildEnv
Date: Sun, 26 May 2024 19:26:32 +0000
Message-ID: <312945.c2132371643@nixpkgs.nixlore.dev>
In-Reply-To: <312945@nixpkgs.nixlore.dev>
References: <312945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312945#issuecomment-2132371643
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think, you are allowed. If we can get the script no by path but via an attribute, that would be better.

I have done so (hacky, because `buildEnv` is a function, but it's not outrageous).

> Or, perhaps, converting buildEnv to mkDerivation is an option?

It may be too distruptive. `buildEnv` is written on the assumption that there won't be any phases, at best a kind of build phase (just so you can run `postBuild`). The new `buildTeXEnv` is split into unpack, configure, build, install and it runs fixup. I'd say they are too different at the moment.

A better solution, at the next round of improvements maybe, is to use `buildEnv` to create an 'unwrapped' output, and let `buildTeXEnv` deal only with actual building (formats, `bin/` wrappers, ConTeXt cache and the likes).
