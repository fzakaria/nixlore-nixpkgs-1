From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] homepage-dashboard: 0.10.9 -> 1.0.4
Date: Sun, 23 Mar 2025 07:44:33 +0000
Message-ID: <391235.rc2009037207@nixpkgs.nixlore.dev>
In-Reply-To: <391235.patch.60ec94a629d2@nixpkgs.nixlore.dev>
References: <391235@nixpkgs.nixlore.dev> <391235.patch.60ec94a629d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391235#discussion_r2009037207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
> @@ -26,63 +27,68 @@ let
> [...]
> -    #
> -    # This patch ensures that the cache implementation respects the env
> -    # variable `NIXPKGS_HOMEPAGE_CACHE_DIR`, which is set by default in the
> -    # wrapper below.
> -    (cd "$out" && patch -p1 <${./prerender_cache_path.patch})
> -
> -    makeWrapper $out/share/homepage/server.js $out/bin/homepage \
> +    makeBinaryWrapper "${lib.getExe nodejs}" $out/bin/homepage \

You can still use makeWrapper here.
