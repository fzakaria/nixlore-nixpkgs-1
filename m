From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: init at 37.393.0
Date: Thu, 06 Jun 2024 14:32:41 +0000
Message-ID: <317764.rc1629671171@nixpkgs.nixlore.dev>
In-Reply-To: <317764.patch.5e97bc3b0a78@nixpkgs.nixlore.dev>
References: <317764@nixpkgs.nixlore.dev> <317764.patch.5e97bc3b0a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317764#discussion_r1629671171
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +    pushd node_modules/.pnpm/re2*/node_modules/re2
> +
> +    mkdir -p $HOME/.node-gyp/${nodejs.version}
> +    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
> +    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
> +    export npm_config_nodedir=${nodejs}
> +    npm run rebuild

could you add a comment explaining why this is required?
