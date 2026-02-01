From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 01 Feb 2026 18:08:48 +0000
Message-ID: <376299.rc2751743099@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2751743099
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +            args.fixupPhase or ''
> +              runHook preFixup
> +
> +              tar --sort=name \
> +                --mtime="@$SOURCE_DATE_EPOCH" \
> +                --owner=0 --group=0 --numeric-owner \
> +                --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
> +                -czf $out $BUN_INSTALL_CACHE_DIR

`-czf $out -C $BUN_INSTALL_CACHE_DIR .` should be more appropriate as it removes `build/tmp.xxxxx` from file paths inside tar archive.
