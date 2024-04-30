From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: 1.5.0 -> 1.6.0
Date: Tue, 30 Apr 2024 12:56:18 +0000
Message-ID: <306546.rc1584771680@nixpkgs.nixlore.dev>
In-Reply-To: <306546.rc1578418144@nixpkgs.nixlore.dev>
References: <306546@nixpkgs.nixlore.dev> <306546.rc1578418144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306546#discussion_r1584771680
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -8,16 +8,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-ci/0Ksmi0uNHIvpZlihWvGeNabzmk+k3fUeuMDVpFeE=";
> +    sha256 = "sha256-UZ6WoUZcnqN9k277ikix91UTnqQsUgZW69vbSNNbyHU=";
>    };
>  
> -  cargoHash = "sha256-IzgVF6SHJjOB48VehQ5taD5iWQXFKLcVBWTEl3ArkGQ=";
> +  cargoHash = "sha256-DLOQnQJtrR7A/elOTVXEnIdLM/FuWYWAPqpbSAXHDMo=";

This seems to be caused by the `native-windows-gui` package having both `README.md` and `readme.md`:

```
❯ tar tf $(nix-build -A kanata.cargoDeps) | fgrep kanata-1.6.0-vendor.tar.gz/native-windows-gui/ | grep -i readme.md
kanata-1.6.0-vendor.tar.gz/native-windows-gui/README.md
kanata-1.6.0-vendor.tar.gz/native-windows-gui/readme.md
```
