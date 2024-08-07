From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 07 Aug 2024 00:43:02 +0000
Message-ID: <301350.rc1706248329@nixpkgs.nixlore.dev>
In-Reply-To: <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1706248329
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +path: attrs:
> +
> +let
> +  # We use `--replace-fail` instead of `--subst-var-by` so that if the thing isn't there, we fail.
> +  subst-var-by = name: value: [
> +    "--replace-fail"
> +    (lib.escapeShellArg "@${toString name}@")
> +    (lib.escapeShellArg (toString value))

```suggestion
    (lib.escapeShellArg value)
```

`toString` is a notoriously odd function for converting values to strings (it just concats lists using `" "` without any escaping!), so I think it's better to only support [string-like](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.strings.isStringLike) values.
