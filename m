From: "brsvh" <brsvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Tue, 10 Dec 2024 08:47:46 +0000
Message-ID: <360662.rc1877608781@nixpkgs.nixlore.dev>
In-Reply-To: <360662.rc1877578106@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.rc1877578106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1877608781
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,305 @@
> [...]
> +    cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +
> +    dontWrapQtApps = true;
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      install -Dm755 ./libhook.so $out/lib/libhook.so

This does not affect normal users, but impacts those using enterprise accounts.
