From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tflint-plugins: small compatibility fixes, version update
Date: Thu, 29 May 2025 15:09:36 +0000
Message-ID: <411805.rc2114171928@nixpkgs.nixlore.dev>
In-Reply-To: <411805.patch.dafc80a06111@nixpkgs.nixlore.dev>
References: <411805@nixpkgs.nixlore.dev> <411805.patch.dafc80a06111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411805#discussion_r2114171928
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-google.nix b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-google.nix
> @@ -25,8 +25,14 @@ buildGoModule rec {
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
