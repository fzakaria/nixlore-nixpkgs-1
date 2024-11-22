From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Fri, 22 Nov 2024 15:40:55 +0000
Message-ID: <358115.rc1854140177@nixpkgs.nixlore.dev>
In-Reply-To: <358115.patch.d2d419c37fd1@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.patch.d2d419c37fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1854140177
X-GitHub-Login: ambroisie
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

If you removed `wrapGAppsHook3`, isn't this a no-op?
