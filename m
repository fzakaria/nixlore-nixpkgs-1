From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Wed, 23 Jul 2025 12:06:46 +0000
Message-ID: <418507.rc2225358946@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.7f4d0b069c54@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.7f4d0b069c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2225358946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      (
> +        unfreeRedistributable
> +        // {
> +          url = "https://partner.steamgames.com/documentation/sdk_access_agreement";
> +        }
> +      )
> +    ];
> +    platforms = lib.platforms.linux;

```
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash
       > g++ -std=c++11 -o SteamworksPy.so -shared -fPIC SteamworksPy.cpp -l steam_api -L.
       > /nix/store/5lx6wcf1i09vywwbg2rp4ig1dqikjii6-binutils-2.44/bin/ld: skipping incompatible ./libsteam_api.so when searching for -lsteam_api
       > /nix/store/5lx6wcf1i09vywwbg2rp4ig1dqikjii6-binutils-2.44/bin/ld: cannot find -lsteam_api: No such file or directory
       > /nix/store/5lx6wcf1i09vywwbg2rp4ig1dqikjii6-binutils-2.44/bin/ld: skipping incompatible ./libsteam_api.so when searching for -lsteam_api
```

```suggestion
    # steamworksSrc is x86_64-linux only
    platforms = [ "x86_64-linux" ];
```
