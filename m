From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rattler-build: init at 0.29.0
Date: Mon, 25 Nov 2024 22:46:25 +0000
Message-ID: <355402.rc1857439844@nixpkgs.nixlore.dev>
In-Reply-To: <355402.patch.099b6c54fb3e@nixpkgs.nixlore.dev>
References: <355402@nixpkgs.nixlore.dev> <355402.patch.099b6c54fb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355402#discussion_r1857439844
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "zip-2.2.0" = "sha256-x6hszqwalPolVn9HJMcCx7BApCOwvY4Q0NmVyFh/eEM=";
> +    };
> +  };

In the meantime `fetchCargoVendor` was merged into nixpkgs, so you should be able to remove `Cargo.lock` from the commit and just add the following:

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "";
```
