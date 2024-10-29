From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artifacts-credprovider: init at 1.3.0
Date: Tue, 29 Oct 2024 14:36:03 +0000
Message-ID: <352009.rc1820931961@nixpkgs.nixlore.dev>
In-Reply-To: <352009.rc1820077900@nixpkgs.nixlore.dev>
References: <352009@nixpkgs.nixlore.dev> <352009.rc1820077900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352009#discussion_r1820931961
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artifacts-credprovider/package.nix b/pkgs/by-name/ar/artifacts-credprovider/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-WEssfdOKMjJ3WD/egD4wA69k+JdB9O/ZWM8RstRJGkA=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r netcore $out/bin

Refactored to use buildDotnetPackage which looks like it outputs it to `lib/dotnet/${pname}` which is more in line with it's plugin usage.
