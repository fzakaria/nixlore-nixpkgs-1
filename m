From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: init at 0.7.1
Date: Sat, 23 Mar 2024 16:20:53 +0000
Message-ID: <289149.rc1536656778@nixpkgs.nixlore.dev>
In-Reply-To: <289149.patch.d0438109dbce@nixpkgs.nixlore.dev>
References: <289149@nixpkgs.nixlore.dev> <289149.patch.d0438109dbce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289149#discussion_r1536656778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +
> +      pnpm config set store-dir "$out"
> +      pnpm install --frozen-lockfile --no-optional --ignore-script
> +
> +      rm -rf "$out"/v3/tmp
> +      for f in $(find "$out" -name "*.json"); do
> +        sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
> +        jq --sort-keys . "$f" | sponge "$f"

A short comment what is supposed to be done here, would help a lot since that is not very standard
