From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 13:47:45 +0000
Message-ID: <324127.rc1712990920@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1712990920
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,318 @@
> [...]
> +
> +    postInstall = ''
> +      mkdir -p $out/share
> +      cp log_conf.json $out/share
> +
> +      cp -r ann $out/${python3.sitePackages}/
> +
> +      makeWrapper ${python3.pkgs.gunicorn}/bin/gunicorn $out/bin/machine-learning \

```suggestion
      makeWrapper ${lib.getExe python3.pkgs.gunicorn} $out/bin/machine-learning \
```
