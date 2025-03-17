From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countryguess: init at 0-unstable-2025-03-04
Date: Mon, 17 Mar 2025 14:55:18 +0000
Message-ID: <387174.rc1998945494@nixpkgs.nixlore.dev>
In-Reply-To: <387174.rc1986153011@nixpkgs.nixlore.dev>
References: <387174@nixpkgs.nixlore.dev> <387174.rc1986153011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387174#discussion_r1998945494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/countryguess/package.nix b/pkgs/by-name/co/countryguess/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  dependencies = with python3Packages; [
> +    art
> +    colorama
> +  ];
> +
> +  # upstream python file lacks shebang
> +  prePatch = ''

Are we not always using gnused in nix? I am not sure.

prePatch is run before applying any patches and is only useful to eg move files or prepare files. If we do changes in prePatch then patches can break.
