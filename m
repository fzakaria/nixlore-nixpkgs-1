From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sun, 07 Jul 2024 00:26:40 +0000
Message-ID: <307880.rc1667500721@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667488485@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667488485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667500721
X-GitHub-Login: reckenrode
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

Thanks, done. I also changed the clang prefix to work the same way (be `"@clang-unwrapped@/bin/"` in the code).
