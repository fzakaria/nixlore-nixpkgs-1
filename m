From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 22:51:15 +0000
Message-ID: <307880.rc1667488485@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667488485
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/package.nix b/pkgs/by-name/cc/cctools/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +      --subst-var-by targetPrefix '${targetPrefix}' \
> +      --subst-var version
> +
> +    # Make sure as’s clang driver uses clang from nixpkgs and finds the drivers in the store.
> +    substituteInPlace as/driver.c \
> +      --subst-var-by clang-unwrapped '${lib.getBin buildPackages.clang.cc}/bin/' \
> +      --replace '../libexec/as/' '${placeholder "gas"}/libexec/as/' \
> +      --replace '../local/libexec/as/' '${placeholder "gas"}/libexec/as/'

```suggestion
      --replace-var-by gas '${placeholder "gas"}'
```
if my suggestion on the as/driver.c is applied.
