From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dukpy: init at 0.4.0
Date: Sun, 14 Jul 2024 15:03:49 +0000
Message-ID: <326984.rc1677152611@nixpkgs.nixlore.dev>
In-Reply-To: <326984.rc1676999979@nixpkgs.nixlore.dev>
References: <326984@nixpkgs.nixlore.dev> <326984.rc1676999979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326984#discussion_r1677152611
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [ mutf8 ];
> +
> +  pythonImportsCheck = [ "dukpy" ];
> +

Adding the following preCheck might be a good idea.
It usually happens because of a problem loading C extension modules.
```nix
preCheck = ''
  rm -r src
  # or
  # cd $out
'';
```
