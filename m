From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Tue, 05 Dec 2023 18:45:40 +0000
Message-ID: <270294.c1841411374@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1841411374
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally this sounds pretty good to me!

> Note: the `nixpkgs.*` options will not be writable by the configuration, instead forcing NixOS to use this Nixpkgs, including any overlays and other configuration.

Problem: A bunch of modules (both in Nixpkgs and third-party) depend on being able to modify `nixpkgs.{overlays,config}` options. I think those should not be read-only.

> `pkg.configuration.config` ✔️

This is rather odd from an outsider perspective. The term "configuration" is already somewhat established for this, but I don't think it's too late to change that. Other ideas are `eval[uation].config` or just `result.config`.

> We could probably use `lib.lazyDerivation` to defer NixOS checks until _instantiation_ (`outPath`, `drvPath`), making this entrypoint into NixOS just as efficient as the general one.

Not a big fan of `lazyDerivation`, but it's probably the least bad option for now.
