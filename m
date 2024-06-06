From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Thu, 06 Jun 2024 02:04:16 +0000
Message-ID: <308317.rc1628678852@nixpkgs.nixlore.dev>
In-Reply-To: <308317.rc1628012036@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev> <308317.rc1628012036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1628678852
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-idprt/package.nix b/pkgs/by-name/cu/cups-idprt/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      x86_64-linux = "x64";
> +      x86-linux = "x86";
> +    };
> +  in ''
> +    runHook preInstall
> +    mkdir -p $out/share/cups/model $out/lib/cups/filter
> +    cp -r filter/${arch}/. $out/lib/cups/filter
> +    cp -r ppd/. $out/share/cups/model

Yes.

```
cp -r ppd/ $out/share/cups/model
```

copies the `ppd` folder to `$out/share/cups/model`, instead of its contents.
