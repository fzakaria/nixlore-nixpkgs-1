From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Fri, 22 Nov 2024 18:30:12 +0000
Message-ID: <358115.rc1854469132@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1854209037@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1854209037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1854469132
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  qtWrapperArgs = lib.optionals trackerSearch [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
> +
> +  dontWrapGApps = true;
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    APP_NAME=qbittorrent${lib.optionalString (!guiSupport) "-nox"}
> +    mkdir -p $out/{Applications,bin}
> +    cp -R $APP_NAME.app $out/Applications

don't ask, this is how it was, didn't look into it enough to see it duplicates it
