From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Wed, 12 Jun 2024 05:34:33 +0000
Message-ID: <318525.rc1635838576@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1635838576
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge/package.nix b/pkgs/by-name/cl/clash-verge/package.nix
> @@ -1,66 +1,116 @@
> [...]
> +    ln -sf ${lib.getExe clash-meta} $out/bin/clash-meta
> +    # nixpkgs doesn't have clash-meta-alpha right now.
> +    ln -sf ${lib.getExe clash-meta} $out/bin/clash-meta-alpha
>  
> -  passthru.updateScript = nix-update-script { };
> +    ln -sf ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/clash-verge/resources
> +    ln -sf ${v2ray-domain-list-community}/share/v2ray/geosite.dat $out/lib/clash-verge/resources
> +    ln -sf ${dbip-country-lite}/share/dbip/dbip-country-lite.mmdb $out/lib/clash-verge/resources/Country.mmdb

```suggestion
    ln -sf ${dbip-country-lite.mmdb} $out/lib/clash-verge/resources/Country.mmdb
```
