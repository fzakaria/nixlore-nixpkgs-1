From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tplay: init at 0.4.5
Date: Wed, 08 Nov 2023 18:20:55 +0000
Message-ID: <266300.rc1387033498@nixpkgs.nixlore.dev>
In-Reply-To: <266300.rc1386964900@nixpkgs.nixlore.dev>
References: <266300@nixpkgs.nixlore.dev> <266300.rc1386964900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266300#discussion_r1387033498
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  env.LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +  meta = {
> +    description = "Terminal Media Player";
> +    homepage = "https://github.com/maxcurzi/tplay";
> +    platforms = lib.platforms.linux;
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ demine ];

Yeah, there isn't one agreed upon policy regarding the usage of `with lib` (and other `with` statement such as `with pkgs`).

Though the _general_ sentiment seems to be that `with lib` at `meta` levels (for packages) and `options` level (for modules) are fine/very-popular, and otherwise it is down to the individual contributor (though my anecdotal experience indicates that they are _mostly_ avoided).
