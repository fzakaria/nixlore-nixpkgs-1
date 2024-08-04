From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-insta: 1.33.0 -> 1.39-unstable-2024-08-22
Date: Sun, 04 Aug 2024 20:11:37 +0000
Message-ID: <332299.rc1703379020@nixpkgs.nixlore.dev>
In-Reply-To: <332299.patch.1bb9dc1f31ed@nixpkgs.nixlore.dev>
References: <332299@nixpkgs.nixlore.dev> <332299.patch.1bb9dc1f31ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332299#discussion_r1703379020
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-insta/default.nix b/pkgs/development/tools/rust/cargo-insta/default.nix
> @@ -5,18 +5,20 @@
> [...]
> +    hash = "sha256-wZ7JvPwMy76O8nkF3RkcIIRe8g1OVUsHpZxAuDSN248=";
>    };
>  
> -  sourceRoot = "${src.name}/cargo-insta";
> +  cargoHash = "sha256-UknrIWu83t2O/hdt7IaYLBxBz2y5dxOfKYrI9wa7AIM=";
>  
> -  cargoHash = "sha256-mEtmZ+wFo1WI1IMNYsVqSVScFDLdiXBbghH7c0l/3NQ=";
> +  doCheck = false;

```suggestion
  # Requires dependency to `rustfmt` but does not matter for packaging.
  checkFlags = [ "--skip=utils::test_format_rust_expression" ];
```
