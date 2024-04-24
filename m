From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Wed, 24 Apr 2024 20:36:42 +0000
Message-ID: <271307.c2075798286@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-2075798286
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this a bit more, I think it should be just like this for now:
```nix
  recurseInto = { components, ... }: <...>;
  includeFile = { name, hasExt, type, ... }: <...>;
```
We shouldn't pass a `components` attribute to `includeFile` for the same reasons as explored in this issue and https://github.com/NixOS/nixpkgs/issues/269504. The `recurseInto`'s `components` should allow the same use cases without the problems.

I think it should be `components` for consistency, because there's already [`lib.path.subpath.components`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.path.subpath.components) in the `lib.path` library.
