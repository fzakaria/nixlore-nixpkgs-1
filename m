From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Mon, 23 Dec 2024 02:32:14 +0000
Message-ID: <360662.rc1895171607@nixpkgs.nixlore.dev>
In-Reply-To: <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1895171607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      read -ra openssl_args < <(pkg-config --libs openssl)
> +      read -ra libpulse_args < <(pkg-config --cflags --libs libpulse)
> +      # Comment out `-D WRAP_FORCE_SINK_HARDWARE` to disable the patch that forces wemeet detects sink as hardware sink
> +      gcc $CFLAGS -Wall -Wextra -fPIC -shared \

```suggestion
      $CC $CFLAGS -Wall -Wextra -fPIC -shared \
```
