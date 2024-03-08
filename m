From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Fri, 08 Mar 2024 18:46:40 +0000
Message-ID: <292993.rc1518157647@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518079670@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518079670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518157647
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    argsWithDefaults = args // {
> +      # default values are not collected in @args, so we need to list them explicitly
> +      inherit enableSystemd gssSupport pythonSupport;
> +
> +      stdenv = stdenv';
> +    };
> +    builder = import ./autotools.nix argsWithDefaults;

> I don't really like splitting things off here:
> 
> * now the derivation is effectively scattered across two files I have to switch back and forth between.

That's the one thing I don't like about it either - I just thought the alternative was even worse: Having both autotools and meson stuff in the same file.

> we're passing random args into the other file without any validation which seems like a source for hard-to-spot mistakes.

I thought so, too, at first - but when working a lot with this in the follow up branches, it turned out to be not that bad. 

> Do you already have a meson-based build lying around somewhere? How much diff is it actually?

I do, but that PoC is from before I made all the cleanups in the next PR (and also before I made some more around "splitting outputs"). Basically after the split to `autotools.nix` here, this file contains two things: Those where I am sure they are autotools specific - and those where I didn't have an idea, yet. So it might well be, that the latter turn out to be way more.

I think for now, we should probably leave the split to `autotools.nix` out of this PR and rather put this commit as the first commit of the actual meson PR. This will make it much easier to judge. An alternative approach could be to just have the split in `generic.nix` like this:

```nix
stdenv.mkDerivation (finalAttrs {
  # shared stuff
} // (if atLeast "16" then {
  # meson stuff
} else {
  # autoconf stuff
}))
```

This would at least prevent having maany conditionals - I think that's what I really want to avoid.
