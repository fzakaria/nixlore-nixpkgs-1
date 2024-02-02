From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 13:40:00 +0000
Message-ID: <278454.rc1476073569@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1476039072@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1476039072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1476073569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  doCheck = true;
> +
> +  postInstall = let
> +    start_script = writeShellScript "start-mealie" ''
> +      export STATIC_FILES="${frontend}"
> +      ${lib.getExe python.pkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
> +    '';

If this is they way through which mealie gets started, I think it is fair to call it mealie. Using `makeWrapper`, you could also set the `PYTHONPATH` correctly, so it wouldn't need to be passed in the systemd unit.
