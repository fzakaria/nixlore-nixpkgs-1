From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 08:15:19 +0000
Message-ID: <278522.rc1460292639@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1452713803@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1452713803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460292639
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-info.nix b/lib/flake-info.nix
> @@ -16,5 +16,8 @@ finalLib: prevLib: # lib overlay
>      versionSuffix =
>        ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
>      revisionWithDefault = default: self.rev or default;
> +
> +    isFlake = true;
> +    nixpkgsStorePathString = toString self;

> `use builtins.storePath to establish a dependency on this nixpkgs' sources`

I believe we'll soon want this to be a [path value](https://nixos.org/manual/nix/stable/language/values#type-path). Nix 2.20 already includes a significant part of the lazy trees infrastructure, so a compatible and reproducible variation of that branch is on the horizon. That is, compatible and reproducible wrt traditional Nix expressions. I do not know if Flakes will change, but it may.

Normally `toString` should not be called on path values, because the result lacks a string context.
In this case, `self` is already string-coercible, thanks to `self.outPath`, so we don't seem to need the positive functionality of `toString` here. I think you've used it to isolate the "path-like" property and expose that in an encapsulated way. I believe this could be done more reliably by returning `self.outPath`, which has the same effect, and does not break if `self.outPath` is changed to a path value.

This will have the effect of passing along Nix 2.18's string with context, but naturally upgrade that to a path value if that becomes the new behavior.

Regardless of how we decide to implement this, I believe this attribute should not be part of the public interface, ie `nixpkgsFlake.lib.trivial.nixpkgsStorePathString` (nor that it is trivial. I think it's the worst name, or on par with "util". Should we have `lib.flake`? Maybe, but certainly not for this purpose.).
Presumably this is for `pkgs.path`, right? I don't see a reason for this to exist as a flake output, because flake consumers can do `nixpkgsFlake + "/some/path"` (not that they should reach into the internals, but that's a different conversation). That does need to be fixed somehow, but my last attempt did not go well: https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1023287913.
Solutions that increase the interface area may well make it much harder to solve the problem properly, so I humbly ask you to remove this attribute.
