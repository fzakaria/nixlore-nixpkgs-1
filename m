From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Fri, 24 Oct 2025 10:55:37 +0000
Message-ID: <334680.c3442500890@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-3442500890
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q: how far do we need to support these recursive types? I.e. through `getSubOptions`

I think `visible = "shallow"` (and `visible = false`) handle that fine for other infinitely-recursive type structures.

It's already possible to have infinitely recursive submodule-option trees; I've done this myself a few times where I have tree structures, e.g.:
https://github.com/nix-community/nixvim/blob/ecb75f49d10fe2823b0822e4e95e53f80e426742/docs/modules/page.nix#L12-L23

Additionally, most `pkgs/pkgs-lib/formats.nix` types are recursive. They handle it by overriding their type `description` (since they don't typically have sub-options anyway).

> Should we use `mkOption` instead ? (Would reduce the amount of things added, and avoid adding a new term)
> 
> But this also requires handling of `readOnly` and `apply`

The [original implementation](https://github.com/NixOS/nixpkgs/pull/257511) did that and just had some assertions that unsupported features were not used:
```nix
if value._type or null != "option" then
  throw "Record field `${lib.escapeNixIdentifier name}` must be declared with `mkOption`."
else if value?apply then
  throw "In field ${lib.escapeNixIdentifier name} records do not support options with `apply`"
else if value?readOnly then
  throw "In field ${lib.escapeNixIdentifier name} records do not support options with `readOnly`"
```
