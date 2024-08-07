From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 07 Aug 2024 00:35:43 +0000
Message-ID: <301350.rc1706244770@nixpkgs.nixlore.dev>
In-Reply-To: <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1706244770
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  has occurred will cause a build failure.
> +
> +  Attribute arguments:
> +
> +  - `path`: A [string-like value](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.strings.isStringLike) of a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path).
> +
> +  - `attrs`: each entry in this set corresponds to a `--subst-var-by` entry in `substitute`.
> +    See https://nixos.org/manual/nixpkgs/stable/#fun-substitute

```suggestion
  # Inputs

  `path` ([Store Path](https://nixos.org/manual/nix/latest/store/store-path.html#store-path) String)
  : The file to substitute values in.

  `attrs` (AttrsOf String)
  : Each entry in this set corresponds to a `--subst-var-by` entry in [`substitute`](https://nixos.org/manual/nixpkgs/stable/#fun-substitute).
```

Using the [documentation conventions](https://github.com/NixOS/nixpkgs/tree/master/doc#documentation-conventions) and some adjustments:
- Don't link to `isStringLike`, I don't think it's helpful here.
- Use the `latest` Nix version link, the `stable` one doesn't seem to exist
- Give a description for `path`
- More brief linking to `substitute`
