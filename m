From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Fri, 06 Jun 2025 23:44:19 +0000
Message-ID: <413892.rc2133078276@nixpkgs.nixlore.dev>
In-Reply-To: <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2133078276
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -39,6 +39,64 @@ let
> [...]
> +        transposed;
> +
> +      /**
> +        Given a list of file names, return a list of test derivations for `nix-build`.
> +
> +        This is like `filter`, but solves the problem that `nix-build` ignores attributes with `.` in their names.
> +      */
> +      filterForNixBuild = paths: lib.concatMap lib.attrValues (lib.attrValues (filter paths));

Would this be more readable as a pipe?

```suggestion
      filterForNixBuild = paths: lib.pipe paths [
        filter
        builtins.attrValues
        (builtins.concatMap builtins.attrValues)
      ];
```

Although, more verbose so maybe not worth it.

---

Alternatively, how about using `collect isDerivation`? Maybe this would be less efficient, but it might convey the intention more clearly:

 ```suggestion
       filterForNixBuild = paths: lib.collect lib.isDerivation (filter paths);
```

?
