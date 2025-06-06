From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Fri, 06 Jun 2025 07:16:38 +0000
Message-ID: <413357.rc2131651329@nixpkgs.nixlore.dev>
In-Reply-To: <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2131651329
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    owner = "nozwock";
> +    repo = "packet";
> +    tag = finalAttrs.version;
> +    hash = "sha256-s3R/RDfQAQR6Jdehco5TD+2GpG4y9sEl0moWMxv3PZE=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;

```suggestion
    inherit (finalAttrs) pname version src;
```

This will force hash to change even if someone forgets. You also have to update the hash after this change.
