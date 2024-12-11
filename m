From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] color-scheme-generator: init at 0.9.2.1
Date: Wed, 11 Dec 2024 20:48:20 +0000
Message-ID: <362977.rc1880958896@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977#discussion_r1880958896
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "color_scheme_generator";
> +    tag = "v${version}";
> +    hash = "sha256-tSoM6MP58vOoKRMQjNq8nKMiVTfS9N/mckchAPcUM0g=";
> +  };
> +
> +  cargoHash = "sha256-A8ld2c8ZcqaZN29Fz085FQy8UpugIDMOKT01r+SfCcc=";
> +
> +  nativeBuildInputs = [ perl ];

It seems we need this because the crates are trying to vendor a version of openssl and sqlite. We can avoid rebuilding these by forcing it to use the libraries already in Nixpkgs

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    openssl
    sqlite
  ];
  
  env = {
    OPENSSL_NO_VENDOR = 1;
  };
```
