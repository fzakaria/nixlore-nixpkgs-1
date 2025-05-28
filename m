From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Wed, 28 May 2025 20:04:57 +0000
Message-ID: <411842.rc2112657996@nixpkgs.nixlore.dev>
In-Reply-To: <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2112657996
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      export LDFLAGS="$LDFLAGS -Wl,--no-as-needed"
> +    '';
> +
> +    postInstall = ''
> +      cd ../epson-inkjet-printer-201310w-1.0.1
> +      cp -a lib64 resource watermark $out
> +      mkdir -p $out/share/cups/model
> +      cp -a ppds/EPSON_L120.ppd $out/share/cups/model

Could be replaced by a single call to install

```suggestion
      install -Dt $out/share/cups/model ppds/EPSON_L120.ppd
```
