From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 31 Jul 2024 01:50:07 +0000
Message-ID: <330589.rc1697791893@nixpkgs.nixlore.dev>
In-Reply-To: <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1697791893
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/trivial.nix b/pkgs/applications/editors/emacs/build-support/trivial.nix
> @@ -2,9 +2,19 @@
> [...]
> +{ pname
> +, version
> +, src
> +, ...
> +}@args:
> +
> +{
>    buildPhase = ''

I decide to ignore the user provided "previous" `args.buildPhase` because I consider `buildPhase` as the key component of this build helper.  The user provided "previous" `args.buildPhase` is likely a mistake.

That being said, users can still change `buildPhase` using `overrideAttrs` like this:

```nix
(trivialBuild {
  ...
}).overrideAttrs (finalAttrs: prevAttrs: {
  buildPhase = ...
})
```

The `buildPhase` and `installPhase` of other two build helpers, `elpaBuild` and `melpaBuild`, also follow this design.

 @ShamrockLee I see your related [comment][1] about factor lang.  Any thoughts here?

---

Instead of ignoring `args.buildPhase`, maybe it is better to emit a warning at eval time like:

```nix
buildPhase = lib.warnIf (args ? buildPhase) "key component `buildPhase` is changed"
  args.buildPhase or ''
    ...
  '';
```

[1]: https://github.com/NixOS/nixpkgs/pull/287852#pullrequestreview-2208970569
