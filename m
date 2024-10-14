From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 14 Oct 2024 23:08:53 +0000
Message-ID: <348390.rc1800216438@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1798648193@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1798648193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1800216438
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38874,4 +38874,13 @@ with pkgs;
> [...]
> +  dnspy = callPackage ../by-name/dn/dnspy/package.nix {
> +    wine = wine64Packages.staging;
> +  };
> +
> +  dnspy32 = callPackage ../by-name/dn/dnspy/package.nix {
> +    wine = winePackages.staging;
> +    is32bit = true;
> +  };

> what does it mean to have dnspy in all-packages as well as by-name? I don't think I've seen that before

A lot of packages do that already[^1] and it's documented in [by-name docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults).

[^1]: ![image](https://github.com/user-attachments/assets/dcdad1d8-9a55-4243-91e3-8b31fce21b79)
