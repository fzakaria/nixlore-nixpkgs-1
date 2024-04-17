From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Wed, 17 Apr 2024 17:14:56 +0000
Message-ID: <303758.rc1569189900@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1569189900
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +      $out/var/lib/gvm/cert-data \
> +      $out/var/lib/gvm/users \
> +      $out/var/lib/gvm/scap-data \
> +      $out/var/lib/gvm/CA \
> +      $out/var/lib/gvm/private/CA \
> +      $out/var/lib/gvm/data-objects \
> +      $out/var/lib/gvm/feed-update.lock
> +    cmake -DSYSCONFDIR=$out/etc \

It's better to split into `installPhase`? Also can `cmakeFlags` handle this?
