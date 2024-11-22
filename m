From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Fri, 22 Nov 2024 18:34:49 +0000
Message-ID: <358115.rc1854474210@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1854140177@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1854140177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1854474210
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -1,77 +1,66 @@
> [...]
> +    ++ lib.optionals (!webuiSupport) [ "-DWEBUI=OFF" ];
>  
> -  qtWrapperArgs = lib.optionals trackerSearch [
> -    "--prefix PATH : ${lib.makeBinPath [ python3 ]}"
> -  ];
> +  qtWrapperArgs = lib.optionals trackerSearch [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
>  
>    dontWrapGApps = true;

Could you please explain more? what was the purpose of that wrapGAppsHook3?

I looked at https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/qb/qbittorrent-enhanced/package.nix which didn't have it and I saw it built and ran without it as well, so I thought it might not be needed anymore, since ninja isn't required anymore, just cmake.
