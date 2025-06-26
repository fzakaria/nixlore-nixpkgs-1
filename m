From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_202101w: init at 1.0.2
Date: Thu, 26 Jun 2025 12:55:31 +0000
Message-ID: <420219.rc2169006411@nixpkgs.nixlore.dev>
In-Reply-To: <420219.patch.6212eaa047ec@nixpkgs.nixlore.dev>
References: <420219@nixpkgs.nixlore.dev> <420219.patch.6212eaa047ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420219#discussion_r2169006411
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-202101w/package.nix b/pkgs/by-name/ep/epson-202101w/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    '';
> +    license = with licenses; [
> +      lgpl21
> +      epson
> +    ];
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.caguiclajmg ];
> +  };

```suggestion
  meta = {
    homepage = "https://www.openprinting.org/driver/epson-202101w";
    description = "Epson printer driver (L1210, L1250, L3200, L3210)";
    longDescription = ''
      This software is a filter program used with the Common UNIX Printing
      System (CUPS) under Linux. It supplies high quality printing with
      Seiko Epson Color Ink Jet Printers.

      To use the driver adjust your configuration.nix file:
        services.printing = {
          enable = true;
          drivers = [ pkgs.epson-202101w ];
        };
    '';
    license = with lib.licenses; [
      lgpl21
      epson
    ];
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [
      caguiclajmg
    ];
  };
```
