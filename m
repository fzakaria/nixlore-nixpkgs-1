From: "div72" <div72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 21 Sep 2024 16:52:29 +0000
Message-ID: <274052.rc1769614772@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1760381428@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1760381428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1769614772
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      # copy built modules to package...
> +      echo "Copying built matrix-sdk-crypto-nodejs modules to package..."
> +      cp -a ${matrix-sdk-crypto-nodejs}/lib/node_modules/* node_modules/
> +      echo "Adding version.txt..."
> +      mkdir -p deps/draupnir/
> +      echo "${version}-nix" > deps/draupnir/version.txt
> +
> +      sed -i 's/corepack //g' deps/draupnir/package.json

@TheArcaneBrony This already uses a fixed-output derivation(the `offlineCache` part), AFAICT if upstream moves to Yarn v4, this package will either need to convert the lockfile to the old version like pgadmin4 or wait until `fetchYarnDeps` to get v2 lockfile support.
