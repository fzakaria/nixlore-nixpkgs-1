From: "Celibistrial" <Celibistrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbfc-linux: init at 0.1.15
Date: Mon, 18 Mar 2024 06:48:31 +0000
Message-ID: <296199.rc1527933192@nixpkgs.nixlore.dev>
In-Reply-To: <296199.rc1527521111@nixpkgs.nixlore.dev>
References: <296199@nixpkgs.nixlore.dev> <296199.rc1527521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296199#discussion_r1527933192
X-GitHub-Login: Celibistrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  hello,
> +  fetchgit,
> +}:
> +stdenv.mkDerivation (finalAttrs: let
> +  buildFlags = ["PREFIX=$(out)" "confdir=/etc"];
> +  installFlags = ["PREFIX=$out" "confdir=$out/etc"];
> +in rec {
> +  inherit buildFlags;

the buildFlags are needed, without them nbfc looks into /usr/local/share/nbfc/configs/  instead of $out/etc/nbfc/configs

Without buildFlags
```
Mar 18 12:15:35 hp-pav systemd[1]: Started NoteBook FanControl service.
Mar 18 12:15:35 hp-pav nbfc_service-start[96144]: Using 'HP Pavilion dk15' as model config
Mar 18 12:15:35 hp-pav nbfc_service-start[96144]: /usr/local/share/nbfc/configs/HP Pavilion dk15.json: No such file or directory
Mar 18 12:15:35 hp-pav systemd[1]: nbfc_service.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
Mar 18 12:15:35 hp-pav systemd[1]: nbfc_service.service: Failed with result 'exit-code'.
```
