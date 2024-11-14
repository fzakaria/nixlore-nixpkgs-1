From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 15:14:34 +0000
Message-ID: <355785.rc1842399049@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842373922@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842373922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842399049
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    cp -R graphql "$out/share/porn-vault/graphql"
> +    cp -R locale "$out/share/porn-vault/locale"
> +    install -Dm644 remix.config.js "$out/share/porn-vault/remix.config.js"
> +    cp -R public "$out/share/porn-vault/public"
> +    cp -R dist "$out/share/porn-vault/dist"
> +    cp -R build "$out/share/porn-vault/build"
> +    cp -R node_modules "$out/share/porn-vault/node_modules"
> +    install -Dm111 ${izzy}/bin/izzy "$out/share/porn-vault/izzy"

> Also, why -m111?

Porn-Vault expects izzy to be 111 and will try to chmod it if it's not. Since izzy is a read-only file here, PV will crash when trying that.
