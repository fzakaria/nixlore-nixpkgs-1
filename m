From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stract: 0-unstable-2024-09-14 -> 0-unstable-2024-12-11
Date: Fri, 24 Jan 2025 08:08:14 +0000
Message-ID: <376162.rc1928292497@nixpkgs.nixlore.dev>
In-Reply-To: <376162.patch.5add3285936d@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev> <376162.patch.5add3285936d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162#discussion_r1928292497
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
> @@ -1,36 +1,79 @@
> [...]
> +      in
> +      "file://${swaggerUi}";
> +  };
> +
> +  # swagger-ui will once more be copied in the target directory during the check phase
> +  # Not deleting the existing unpacked archive leads to a `PermissionDenied` error
> +  preCheck = ''
> +    rm -rf target/${stdenv.hostPlatform.config}/release/build/

This won't always be correct.

```suggestion
    rm -rf target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/build/
```
