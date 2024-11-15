From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 01:46:46 +0000
Message-ID: <355785.rc1843088838@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1843064084@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1843064084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843088838
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 porn-vault.sh "$out/bin/porn-vault"
> +    install -Dm644 package.json config.example.json remix.config.js -t $out/share/porn-vault
> +    cp -R public dist build node_modules graphql locale -t $out/share/porn-vault
> +    install -Dm111 ${izzy}/bin/izzy "$out/share/porn-vault/izzy"

As I mentioned in a different comment above, izzy does need to be copied and to have a 111 chmod.
