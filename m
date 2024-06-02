From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Sun, 02 Jun 2024 14:37:40 +0000
Message-ID: <308317.rc1623456732@nixpkgs.nixlore.dev>
In-Reply-To: <308317@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1623456732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-idprt/package.nix b/pkgs/by-name/cu/cups-idprt/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      x86-linux = "x86";
> +    };
> +  in ''
> +    runHook preInstall
> +    mkdir -p $out/share/cups/model
> +    mkdir -p $out/lib/cups/filter
> +    cp -r idprt_tspl_printer_linux_driver_v1.4.2/filter/${arch}/. $out/lib/cups/filter
> +    cp -r idprt_tspl_printer_linux_driver_v1.4.2/ppd/. $out/share/cups/model

```suggestion
    cp -r idprt_tspl_printer_linux_driver_v${version}/filter/${arch}/. $out/lib/cups/filter
    cp -r idprt_tspl_printer_linux_driver_v${version}/ppd/. $out/share/cups/model
```
