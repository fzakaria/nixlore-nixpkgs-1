From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Fri, 12 Jan 2024 00:15:39 +0000
Message-ID: <271493.rc1449572807@nixpkgs.nixlore.dev>
In-Reply-To: <271493.rc1449467964@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.rc1449467964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1449572807
X-GitHub-Login: kirillrdy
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

ok i see

as you can see from ofborg, the hash is different. The difficulty with fixed output derivations is that they must always produce same output. I get same hash as ofborg ( this is on x86_64-linux ) we'll need to figure out why content is different and try to fix it.
