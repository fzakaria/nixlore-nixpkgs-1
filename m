From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP terraform-providers: remove registry dependency
Date: Wed, 07 Feb 2024 09:35:22 +0000
Message-ID: <269106.rc1481180392@nixpkgs.nixlore.dev>
In-Reply-To: <269106.patch.280f3a2e41fd@nixpkgs.nixlore.dev>
References: <269106@nixpkgs.nixlore.dev> <269106.patch.280f3a2e41fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269106#discussion_r1481180392
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -25,10 +25,10 @@ let
> [...]
>       , mkProviderFetcher ? fetchFromGitHub
>       , mkProviderGoModule ? buildGoModule
> -       # "https://registry.terraform.io/providers/vancluever/acme"
> +       # "https://github.com/vancluever/terraform-provider-acme"
>       , homepage ? ""
>         # "registry.terraform.io/vancluever/acme"
> -     , provider-source-address ? lib.replaceStrings [ "https://registry" ".io/providers" ] [ "registry" ".io" ] homepage
> +     , provider-source-address ? "registry.terraform.io/${owner}/${lib.removePrefix "terraform-provider-" repo}"

```suggestion
     , registry ? "registry.opentofu.org"
     , provider-source-address ? "${registry}/${owner}/${lib.removePrefix "terraform-provider-" repo}"
```
