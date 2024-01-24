From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Reopen #263082 "make-derivation.nix: lib.warn if drv.__spliced missing"
Date: Wed, 24 Jan 2024 07:13:44 +0000
Message-ID: <283295.rc1464412201@nixpkgs.nixlore.dev>
In-Reply-To: <283295.patch.6a3ff7b0f27e@nixpkgs.nixlore.dev>
References: <283295@nixpkgs.nixlore.dev> <283295.patch.6a3ff7b0f27e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283295#discussion_r1464412201
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -287,32 +352,89 @@ else let
> [...]
> +            # interpolation (e.g. "cat blah | ${buildPackages.jq}").
> +            # For dependencies, you control which packageset is used
> +            # by *which attribute you put the dependency in* -- if
> +            # you put it in `depsBuildHost`, it will get pulled from
> +            # `pkgsBuildHost`.
> +            #
> +            # Please take a moment to try to fix your PR.  If you
> +            # can't get it fixed, ping @amjoseph-nixpkgs who can

This should be probably changed than:

```suggestion
            # can't get it fixed, ping @amjoseph-nixpkgs who can
```
