From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Tue, 04 Feb 2025 21:15:18 +0000
Message-ID: <379411.rc1941906156@nixpkgs.nixlore.dev>
In-Reply-To: <379411.rc1941874302@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.rc1941874302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1941906156
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -57,6 +57,39 @@ let
>      description = "An evaluation of Nixpkgs; the top level attribute set of packages";
>    };
>  
> +  platformAttrsBlacklist = [
> +    "parsed"
> +    # FIXME: should this blacklist contain any other attr names?
> +  ];

This is the odd thing about `lib.systems.elaborate`. Essentially all *derived* values should not be set by the user. But some of the attrs are sometimes derived and sometimes not.

Valid Example:

```
{
  config = "riscv64-none-elf";
  libc = "newlib";
}
```

Invalid Example:

```
{
  config = "powerpc64le-unknown-linux-musl";
  libc = "newlib";
}
```

This will be **very** hard to encode properly - essentially you'd be fixing `systems.elaborate` that way.

> Sure, but how do we define what is user-defined?

There is some place where the user explicitly specifies their configuration for the system. They might run native and just have a single `{ system = "..."; }` or so. They might try to run a system fully on musl, so maybe `{ config = "x86_64-unknown-linux-musl"; }`. Or built via LLVM, or they might be cross-compiling something etc... - in all those cases they explicitly specify some values.

Then, two things happens to those values:
- they are passed on, e.g. from nixos to nixpkgs
- they might be extended by package set modifiers like `pkgsStatic` etc.

Everything that is either defined by the user directly or added via a package set like `pkgsStatic` is allowed. Everything that is only derived via `systems.elaborate` is not.

You can't hardcode this.

---

Let me phrase it otherwise: We can't guard against *invalid values*, which are passed to the nixos/nixpkgs module. We can only guess from the input that the user used a wrong **code pattern** (i.e. they passed an elaborated system), so we try to give them a hint, otherwise everything else breaks down.
