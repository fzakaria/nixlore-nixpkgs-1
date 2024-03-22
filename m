From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenv: init 1.2.0
Date: Fri, 22 Mar 2024 10:02:43 +0000
Message-ID: <297642.rc1535336719@nixpkgs.nixlore.dev>
In-Reply-To: <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
References: <297642@nixpkgs.nixlore.dev> <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297642#discussion_r1535336719
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with lib; {
> +    description =
> +      "OpenTofu, Terraform and Terragrunt version manager, written in Go.";
> +    mainProgram = "tenv";
> +    homepage = "https://github.com/tofuutils/tenv";
> +    license = licenses.apache_2_0;
> +    maintainers = with maintainers; [ rmgpinto ];
> +  };

```suggestion
  meta = {
    description = "A version manager for OpenTofu, Terraform and Terragrunt written in Go";
    homepage = "https://github.com/tofuutils/tenv";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ rmgpinto ];
  };
```
Avoid using `with`.
Feel free to improve on description.
`description` should be in a single line.

mainProgram is unnecessary when name equates package name. Test running  with `nix run .#tenv` (I have not tested)
