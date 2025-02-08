From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 14:13:15 +0000
Message-ID: <380342.rc1947833013@nixpkgs.nixlore.dev>
In-Reply-To: <380342.rc1947772692@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.rc1947772692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947833013
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -421,6 +421,11 @@ let
>            isNoStdTarget =
>              any (t: hasInfix t final.rust.rustcTarget) ["-none" "nvptx" "switch" "-uefi"];
>          };
> +      } // {
> +        _type = "platform";
> +        override = if allArgs._type or null == "platform" then allArgs.override else (
> +          newArgs: elaborate (allArgs // newArgs)

> > This utility only makes sense for functions that accept an argument set and return an attribute set.
> 
> Since we accept a bare string as argument as well, would this be a problem?

We'd have to normalise the input first. One way to do that would be with a thin-wrapper around a private function:
```nix
# Public interface
elaborate =
  systemOrArgs:
  makeOverridable elaborate' (systemToAttrs systemOrArgs);

# Private implementation
elaborate' =
  allArgs:
  # ...
```

> > 2\. Allow more flexible usage (call `override` with either attrs or function)
> 
> I'm not sure whether we actually need (or want!) that flexibility.

That's fair.

I was wondering if it'd be useful for other use-cases beyond what you had in mind, but IDK what those would actually be...

I see no reason to over-complicate this for hypothetical scenarios if the simple approach works fine for what you need now.
