From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretls: init at 3.8.1
Date: Thu, 27 Mar 2025 18:56:41 +0000
Message-ID: <393761.rc2017448364@nixpkgs.nixlore.dev>
In-Reply-To: <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev> <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761#discussion_r2017448364
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretls/package.nix b/pkgs/by-name/li/libretls/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    libtool
> +    openssl
> +    pkg-config
> +  ];

I would recommend enabling `strictDeps` to help with the separation of build-time dependencies (`nativeBuildInputs`) and runtime dependencies (`buildInputs`). If I am not mistaken, the following should work:

```suggestion
  nativeBuildInputs = [
    pkg-config
    autoconf
    automake
    libtool
  ];

  buildInputs = [ openssl ];

  strictDeps = true;
```
