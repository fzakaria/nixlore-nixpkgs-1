From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Thu, 04 Apr 2024 06:52:16 +0000
Message-ID: <301350.rc1551025760@nixpkgs.nixlore.dev>
In-Reply-To: <301350.r1978865301@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.r1978865301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1551025760
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-attrs.nix b/pkgs/build-support/substitute/substitute-attrs.nix
> @@ -0,0 +1,40 @@
> [...]
> +  `substituteAll` but have fewer pitfalls.
> +
> +  Attribute arguments:
> +
> +  - `srcOrAttrs`: either the path to the file to substitute, or an attrset that fits into `substitute`
> +
> +  - `attrs`: each entry in this set corresponds to a `--subst-var-by` entry in `substitute`.
> +    See https://nixos.org/manual/nixpkgs/stable/#fun-substitute

What if we picked `--replace`? Then this function would be capable of any replacement, and it'd be more obvious what's going on, for newcomers, just by looking at a call site.

From the following, it's easy to guess correctly what's going on:

```nix
replace { "@shell@" = pkgs.runtimeShell; } ./script.sh
```

It's also easier to find. Even if you're not familiar with our odd `@` convention in Nixpkgs, you can grep the whole thing (`@shell@`) to find its definition. This would be particularly effective in a codebase that isn't Nixpkgs itself.
