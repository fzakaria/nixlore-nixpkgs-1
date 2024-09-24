From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.salib: init at 1.5.1
Date: Tue, 24 Sep 2024 01:16:45 +0000
Message-ID: <343803.rc1772409847@nixpkgs.nixlore.dev>
In-Reply-To: <343803.patch.347eeaa07b62@nixpkgs.nixlore.dev>
References: <343803@nixpkgs.nixlore.dev> <343803.patch.347eeaa07b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343803#discussion_r1772409847
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/salib/default.nix b/pkgs/development/python-modules/salib/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    dependencies = with python3Packages; [
> +      numpy
> +      scipy
> +      matplotlib
> +      pandas
> +      multiprocess
> +      pathos
> +    ];

```suggestion
    ];
    
    optional-dependencies = {
      distributed = [ pathos ];
    };
```
https://github.com/SALib/SALib/blob/6fb0a9c144692be5993e50dc99575eab44c192be/pyproject.toml#L42-L45
