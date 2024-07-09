From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Tue, 09 Jul 2024 13:55:32 +0000
Message-ID: <325779.rc1670578008@nixpkgs.nixlore.dev>
In-Reply-To: <325779.rc1670521010@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.rc1670521010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1670578008
X-GitHub-Login: deejayem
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

As far as I can tell, 755 is the default for `install`, but whether I specify it or not, the file ends up as r-xr-xr-x, so something must be removing the write bit. So I've changed it to use -t, but have left off the permissions for now, as there are plenty of examples that leave this off.
