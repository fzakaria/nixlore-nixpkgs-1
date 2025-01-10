From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] migrate-to-uv: init at 0.2.1
Date: Fri, 10 Jan 2025 21:49:45 +0000
Message-ID: <372744.rc1911484462@nixpkgs.nixlore.dev>
In-Reply-To: <372744.patch.7b5548842c6e@nixpkgs.nixlore.dev>
References: <372744@nixpkgs.nixlore.dev> <372744.patch.7b5548842c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372744#discussion_r1911484462
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/migrate-to-uv/package.nix b/pkgs/by-name/mi/migrate-to-uv/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "migrate-to-uv";
> +    rev = version;
> +    hash = "sha256-LA2tzTD3e6IPmeYHWKFD+PIsl6hsvfpYDKhN9upttHI=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };

```suggestion
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit src pname version;
    hash = "sha256-aiUCLRHCntJKZGCNdyfFCyRdIP+9Fr8yVzaDVct9Dv8=";
  };
```

Since the `Cargo.lock` provided by upstream seems to be up to date you don't need to add this file here
