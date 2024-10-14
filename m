From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 14 Oct 2024 22:57:12 +0000
Message-ID: <348390.rc1800209751@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1798648193@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1798648193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1800209751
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

I guess logically all-packages takes precedence.  And I see why it would be tricky to do this in by-name with the way `wine` is handled.

It's probably better for it not to be in by-name at all if it's going to be like this.
