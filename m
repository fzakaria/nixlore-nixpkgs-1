From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim-ui: init at 3.7.1
Date: Thu, 26 Jun 2025 10:21:09 +0000
Message-ID: <420151.rc2168728830@nixpkgs.nixlore.dev>
In-Reply-To: <420151.rc2168572145@nixpkgs.nixlore.dev>
References: <420151@nixpkgs.nixlore.dev> <420151.rc2168572145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420151#discussion_r2168728830
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp --archive dist/* $out/
> +  '';

@acid-bong , I am sorry but `install -T dist $out` didn't work and I prefer `cp` for recursive installation of directory tree. I replaced `install` back to `cp`, but applied all your other changes.
