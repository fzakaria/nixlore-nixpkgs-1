From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: move to pkgs/by-name, combine full and minimal definitions
Date: Mon, 24 Mar 2025 16:45:18 +0000
Message-ID: <392518.rc2010562491@nixpkgs.nixlore.dev>
In-Reply-To: <392518.patch.3e6009846aed@nixpkgs.nixlore.dev>
References: <392518@nixpkgs.nixlore.dev> <392518.patch.3e6009846aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392518#discussion_r2010562491
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/racket/package.nix b/pkgs/by-name/ra/racket/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +    [
> +      # > docs failure: ftype-ref: ftype mismatch for #<ftype-pointer>
> +      # "--enable-check"
> +      "--enable-csonly"
> +      "--enable-liblz4"
> +      "--enable-libz"
> +    ]
> +    ++ lib.optional disableDocs "--disable-docs"

```suggestion
    ++ lib.optionals disableDocs [ "--disable-docs" ]
```
