From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Wed, 25 Dec 2024 04:10:28 +0000
Message-ID: <367176.rc1897087999@nixpkgs.nixlore.dev>
In-Reply-To: <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1897087999
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    rev = "v" + version;
> +    hash = "sha256-LKtdwQbsPNEu3EDTowOXeFmi5OHOU3kq5f5xxevBjtM=";
> +  };
> +  cargoHash = "sha256-iRaNpQ/XG++7nSzzBI9C/yamGci1vnPiq8weMjkg9Sw=";
> +  postInstall = ''
> +    mkdir -p $out/lib/udev/rules.d
> +    install -m 444 ${./.}/50-blackmagic.conf $out/lib/udev/rules.d/

```suggestion
    install -Dm 444 ${./50-blackmagic.conf} $out/lib/udev/rules.d/
```
