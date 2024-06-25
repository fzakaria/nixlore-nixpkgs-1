From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flake.nix
Date: Tue, 25 Jun 2024 20:02:04 +0000
Message-ID: <322451.c2189866892@nixpkgs.nixlore.dev>
In-Reply-To: <322451@nixpkgs.nixlore.dev>
References: <322451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322451#issuecomment-2189866892
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way for me to tell how it ends up in the flake.lock?
> 
> ```
>     "systems_7": {
>       "locked": {
>         "lastModified": 1681028828,
>         "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
>         "path": "/nix/store/yj1wxm9hh8610iyzqnz75kvs6xl8j3my-source",
>         "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
>         "type": "path"
>       },
>       "original": {
>         "id": "systems",
>         "type": "indirect"
>       }
>     },
> ```

Seems to be an input of nix-citizen if I read that correctly 
https://github.com/mem101296/NixOS-dotfiles/blob/b899d1f7538cfae58cf12281390b0e8fd4636b4a/flake.lock#L454

That commit here seems to have override their lock file with a store path https://github.com/LovingMelody/nix-citizen/commit/dcc65e3e76f926fb6cb81bf903a6ffc7bdaa84aa
