From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tflint-plugins: small compatibility fixes, version update
Date: Thu, 29 May 2025 15:09:23 +0000
Message-ID: <411805.rc2114171544@nixpkgs.nixlore.dev>
In-Reply-To: <411805.patch.b5cf84bb2d54@nixpkgs.nixlore.dev>
References: <411805@nixpkgs.nixlore.dev> <411805.patch.b5cf84bb2d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411805#discussion_r2114171544
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix
> @@ -6,25 +6,37 @@
> [...]
>    postInstall = ''
> +    # allow use as a versioned dependency, i.e., with `source = ...` and
> +    # `version = ...` in `.tflintrc`:
>      mkdir -p $out/github.com/terraform-linters/${pname}/${version}
>      mv $out/bin/${pname} $out/github.com/terraform-linters/${pname}/${version}/
> +
> +    # allow use as an unversioned dependency, e.g., if one wants `.tflintrc` to
> +    # rely on flake.nix to pin versions:

```suggestion
    # solely rely on Nix to pin versions:
```

flake.nix is only one (and experimental) way to do it. The point here is that you rely on Nix the package manager and the versions it makes available in the environment.
