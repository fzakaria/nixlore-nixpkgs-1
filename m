From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 12 Aug 2024 00:01:01 +0000
Message-ID: <324127.rc1713084337@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1713012681@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1713012681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713084337
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/machine-learning.nix b/pkgs/by-name/im/immich/machine-learning.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    makeWrapper ${lib.getExe python3.pkgs.gunicorn} $out/bin/machine-learning \
> +      --prefix PYTHONPATH : "$out/${python3.sitePackages}:$PYTHONPATH" \
> +      --set-default MACHINE_LEARNING_WORKERS 1 \
> +      --set-default MACHINE_LEARNING_WORKER_TIMEOUT 120 \
> +      --set-default MACHINE_LEARNING_CACHE_FOLDER /var/cache/immich \
> +      --set-default IMMICH_HOST 127.0.0.1 \
> +      --set-default IMMICH_PORT 3003 \

I think there are mulitple examples floating about in nixpkgs, but in any case this _is_ kind of options we've made up. They are used in the very next line:

```
--add-flags "app.main:app -k app.config.CustomUvicornWorker \
        -w \"\$MACHINE_LEARNING_WORKERS\" \
        -b \"\$IMMICH_HOST:\$IMMICH_PORT\" \
        -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\"
        --log-config-json $out/share/log_conf.json"
```

Having the wrapper is nice, since NixOS and nixpkgs should have separation. Giving this wrapper defaults then is a good courtesy.

If possible things in `pkgs` shouldn't be developed with too many assumptions around what the `nixos/` will do with them.

Though I think that us adding these environment variables is kind of weird in itself. Surely the module could just be setting `-w`, `-b`, and `-t` itself directly?

In any case the wrapper should either not read environment-variables at all (therefore they shouldn't go in `services.immich.machine-learning.environment`), or it should set some defaults
