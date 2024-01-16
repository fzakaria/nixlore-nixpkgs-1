From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 17:29:29 +0000
Message-ID: <276866.rc1453749902@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453749902
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +                else
> +                  { BUPSTASH_REPOSITORY = r; }
> +              );
> +
> +            serviceConfig = {
> +              Type = "oneshot";
> +              RuntimeDirectory = "bupstash/${name}.${repo}";
> +              StateDirectory = "bupstash/${name}.${repo}";

```suggestion
              CacheDirectory = "bupstash/${name}.${repo}";
              StateDirectory = "bupstash/${name}.${repo}";
```

The sendlog should go into `CacheDirectory=`, since losing it does not amount to data loss.

I think he `StateDirectory` is likely only useful for any state the module wants to track, like repo initialization.
