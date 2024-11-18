From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 18 Nov 2024 23:50:52 +0000
Message-ID: <313497.c2484409256@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2484409256
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you planning to support flakes? With the C++ version we wouldn't have to rely on `builtins.getFlake`

There are a few ways to do this and get around the fact that running nix code in the context of a flake is way too hard for no reason. One way to do this is using `--apply`on `nix eval`. Being involved in maintaining the Nix implementations, this is our problem, and if there is no viable option, we will have to fix the CLI to be able to do this kind of obvious thing that has been broken for years.

The flake support in `nixos-option` is already nonexistent, and I think it is a *super* bad example to be setting to have this kind of Nix language inspection tooling be impossible to write except in C++.

My immediate answer is "don't worry about it", and my longer-term answer is "this *must* be possible [or made to be possible] because it would be fundamentally unserious of Nix/Lix to not be able to build this".

We need to get a nixos-option that is not a long-term maintenance burden merged, and then we can discuss how to get the flakes to work. It is no regression to not support flakes, since nixos-option already does not support flakes, and it is much more important IMO to have it in a maintainable state where it does not break every single Nix release (and completely not support Lix either!).
