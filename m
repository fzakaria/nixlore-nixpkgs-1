From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 19:24:13 +0000
Message-ID: <336824.rc1729424128@nixpkgs.nixlore.dev>
In-Reply-To: <336824.patch.e33bdf892195@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.patch.e33bdf892195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729424128
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +        )
> +        libX11
> +        libICE
> +        libSM
> +        libXcursor
> +        libXrandr
> +        libXext
> +        libXi

Should any of these be _propagated_ inputs?

I'm not very confident in knowing which to use when, but if `avalonia` is itself a dependency of other packages, should these be propagated as transitive dependencies to said packages? Assuming that's even what `propagatedBuildInputs` does
