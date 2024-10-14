From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 14 Oct 2024 15:09:58 +0000
Message-ID: <348390.rc1799695900@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1798648193@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1798648193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1799695900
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

For debugging you need the same process bitness as the process you want to debug.
I think we could get away with compiling dnSpy as non-self-contained once and then making 2 scripts that use win-x64/win-x86 dotnet-runtime, but upstream releases as 2 self-contained zips currently.
