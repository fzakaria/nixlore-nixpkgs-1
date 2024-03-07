From: "xaverhimmelsbach" <xaverhimmelsbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-backup: init at 0-unstable-2023-02-24
Date: Thu, 07 Mar 2024 13:00:11 +0000
Message-ID: <293368.rc1516112204@nixpkgs.nixlore.dev>
In-Reply-To: <293368.rc1515215478@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev> <293368.rc1515215478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368#discussion_r1516112204
X-GitHub-Login: xaverhimmelsbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-backup/package.nix b/pkgs/by-name/sp/spotify-backup/package.nix
> @@ -14,14 +15,12 @@ python3.pkgs.buildPythonPackage {
> [...]
> +    python3
> +  ];
> 
> -  postInstall = ''
> -    mv -v $out/bin/spotify-backup.py $out/bin/spotify-backup
> +  installPhase = ''
> +    install -Dm755 spotify-backup.py $out/bin/spotify-backup
>    '';

Thanks for the pointers! I opted for calling the hooks in installPhase.
