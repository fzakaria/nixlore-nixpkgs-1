From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 14:59:45 +0000
Message-ID: <355785.rc1842373922@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842373922
X-GitHub-Login: pluiedev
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

Could be collapsed by using `-t`. Also, why `-m111`?
```suggestion
	install -Dm644 package.json config.example.json remix.config.js ${lib.getExe izzy} -t $out/share/porn-vault
    cp -R public dist build node_modules graphql locale -t $out/share/porn-vault
```
