From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pdf: 0.1.8 -> 0.1.10
Date: Tue, 06 Aug 2024 20:26:03 +0000
Message-ID: <332655.rc1706073524@nixpkgs.nixlore.dev>
In-Reply-To: <332655.patch.6938e9d22fe8@nixpkgs.nixlore.dev>
References: <332655@nixpkgs.nixlore.dev> <332655.patch.6938e9d22fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332655#discussion_r1706073524
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-pdf/default.nix b/pkgs/tools/text/mdbook-pdf/default.nix
> @@ -34,10 +32,8 @@ rustPlatform.buildRustPackage rec {
> [...]
>    DOCS_RS=true;
>  
> -  # # Stop formating with rustfmt, pending version update for
> -  # # https://github.com/mdrokz/auto_generate_cdp/pull/8
> -  # # to remove rustfmt dependency
> -  # DO_NOT_FORMAT=true;
> +  # Stop formating with rustfmt
> +  DO_NOT_FORMAT=true;

```suggestion
  # Stop formatting with rustfmt
  env.DO_NOT_FORMAT = true;
```
