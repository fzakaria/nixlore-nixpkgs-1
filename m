From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 19:10:05 +0000
Message-ID: <278454.rc1476557345@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1476557345
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    sqlalchemy
> +    tzdata
> +    uvicorn
> +  ];
> +
> +  start_script = writeShellScript "start-mealie" ''
> +    ${lib.getExe python.pkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
> +  '';

Please use a let bindings rather than adding attrs to the drv.
