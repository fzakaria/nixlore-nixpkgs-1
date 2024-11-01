From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 13:21:52 +0000
Message-ID: <332699.rc1825812021@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825803832@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825803832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825812021
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/common.nix b/nixos/modules/services/libeufin/common.nix
> @@ -58,54 +49,42 @@ libeufinComponent:
> [...]
> -                echo "Bank initialisation complete"
> -              fi
> -            '';
>          };
>  
>          # Database Initialisation
> -        "${serviceName}-dbinit" =
> +        libeufin-dbinit =

The contents will be appended in one single service `libeufin-dbinit`. For example, the start script will initialize the bank, then the nexus:

```sh
#!/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash
set -e

/nix/store/4cvdvyaqpvcla1m7ks6n95ln33hncn4h-libeufin-0.13.0/bin/libeufin-bank dbinit -L debug -c /nix/store/lfhm2saxf9vjyrrdr5ni9p7pvg8abmym-generated-libeufin.conf

/nix/store/4cvdvyaqpvcla1m7ks6n95ln33hncn4h-libeufin-0.13.0/bin/libeufin-nexus dbinit -L debug -c /nix/store/lfhm2saxf9vjyrrdr5ni9p7pvg8abmym-generated-libeufin.conf
```

That's why we don't have to worry about them running at the same time and conflicting anymore.
