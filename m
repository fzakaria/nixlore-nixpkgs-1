From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 14 Oct 2024 22:47:44 +0000
Message-ID: <348390.rc1800205058@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1798648193@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1798648193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1800205058
X-GitHub-Login: corngood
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

I was just curious.  it sounds like there's a good reason for it.

As for the `by-name` thing:

- what does it mean to have `dnspy` in all-packages as well as by-name?  I don't think I've seen that before.  which takes precedence?

- I'd probably just add `by-name/dn/dnspy32/package.nix` and use `override` in it
