From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Thu, 22 Aug 2024 09:33:56 +0000
Message-ID: <335998.rc1726707004@nixpkgs.nixlore.dev>
In-Reply-To: <335998.patch.766b1bc091de@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev> <335998.patch.766b1bc091de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#discussion_r1726707004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,66 +1,173 @@
> [...]
> +    ];
> +    inherit version;
> +    src = src-service;
> +    pname = "${pname}-service";
> +    sourceRoot = "${src-service.name}";
> +    cargoLock = {
> +      lockFile = ./Cargo-service.lock;
> +    };

```suggestion
    pname = "${pname}-service";
    inherit version;

    src = src-service;
    sourceRoot = src-service.name;

    nativeBuildInputs = [
      pkg-config
      rustPlatform.cargoSetupHook
    ];

    buildInputs = [
      openssl
      webkitgtk
    ];

    env = {
      OPENSSL_NO_VENDOR = 1;
    };    

    cargoLock = {
      lockFile = ./Cargo-service.lock;
    };
```
