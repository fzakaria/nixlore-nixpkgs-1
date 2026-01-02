From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] highscore: init at 0-unstable-2026-01-01
Date: Fri, 02 Jan 2026 17:19:29 +0000
Message-ID: <368431.rc2658101061@nixpkgs.nixlore.dev>
In-Reply-To: <368431.patch.2e3012d86710@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev> <368431.patch.2e3012d86710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431#discussion_r2658101061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highscore/package.nix b/pkgs/by-name/hi/highscore/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  dontWrapGApps = true;
> +
> +  # symlinkJoin doesn't run other build phases
> +  postBuild = ''
> +    rm $out/share/dbus-1/services/app.drey.Highscore.service
> +    sed "s|Exec=.*/highscore|Exec=$out/bin/highscore|" \

Can’t we do `substitute --replace-fail` to make sure it continues to work if they e.g. switch to FQDN program name?
