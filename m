From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.harlequin-mysql: init at 0.3.0
Date: Mon, 18 Nov 2024 09:43:01 +0000
Message-ID: <353633.rc1846187532@nixpkgs.nixlore.dev>
In-Reply-To: <353633.patch.67ccf5a8ae5a@nixpkgs.nixlore.dev>
References: <353633@nixpkgs.nixlore.dev> <353633.patch.67ccf5a8ae5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353633#discussion_r1846187532
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-Ru9CxbZYVo9TQO5TwkHLEzPz4EkUgHwfg3Qeg1F4eLM=";
> +  };
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  dependencies = with python3Packages; [

```suggestion
  dependencies = [
```
Please use `mysql-connector` directly.
`python3Packages` is currently an alias for `python312Packages`, so it will break other version package sets, for example `python311Packages.harlequin-mysql`.
