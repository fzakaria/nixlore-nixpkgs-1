From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Wed, 10 Jul 2024 22:38:45 +0000
Message-ID: <325779.rc1673133971@nixpkgs.nixlore.dev>
In-Reply-To: <325779.rc1670521010@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.rc1670521010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1673133971
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D wcurl $out/bin/wcurl

> As far as I can tell, 755 is the default for `install`, but whether I specify it or not, the file ends up as r-xr-xr-x, so something must be removing the write bit.

nix only tracks the executable bit permission, all other permissions are ignored: https://nix.dev/manual/nix/2.23/store/file-system-object
