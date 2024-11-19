From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qucs-s: 24.1.0 -> 24.4.1
Date: Tue, 19 Nov 2024 16:27:41 +0000
Message-ID: <348331.rc1848680090@nixpkgs.nixlore.dev>
In-Reply-To: <348331.patch.833cac9d9019@nixpkgs.nixlore.dev>
References: <348331@nixpkgs.nixlore.dev> <348331.patch.833cac9d9019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348331#discussion_r1848680090
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qucsator-rf/package.nix b/pkgs/by-name/qu/qucsator-rf/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    dos2unix
> +  ];
> +
> +  buildInputs = lib.optionals withAdms [ adms ];
> +
> +  cmakeFlags = [
> +    "-DBISON_DIR=${bison}/bin"
> +    "-DWITH_ADMS=${if withAdms then "ON" else "OFF"}"

```suggestion
    (lib.cmakeBool "WITH_ADMS" withAdms)
```
You could also use cmakeFeature for the other flag
