From: "lcscosta" <lcscosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Fri, 12 Jan 2024 00:00:49 +0000
Message-ID: <271493.rc1449556965@nixpkgs.nixlore.dev>
In-Reply-To: <271493.rc1449467964@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.rc1449467964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1449556965
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +        sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
> +        jq --sort-keys . $f | sponge $f
> +      done
> +    '';
> +
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-DTsT30o2BcXqqQW7uKtIexGoPT1KTxqPgDxOh+16olY=";

Hi @kirillrdy, we need to create a `fetchPnpmDeps`. Unfortunately, this project uses only pnpm as its node-modules manager. The nix-packages with pnpm as node manager will be a little bit hard to read/maintain with this necessary workaround for downloading node-modules.

Another examples with the same implementation logic:

pkgs/applications/misc/pot/default.nix
pkgs/applications/networking/geph/default.nix
pkgs/by-name/ve/vesktop/package.nix
