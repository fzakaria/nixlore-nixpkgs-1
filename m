From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arouteserver: init at 1.23.1
Date: Sun, 03 Nov 2024 16:04:25 +0000
Message-ID: <353218.rc1827013613@nixpkgs.nixlore.dev>
In-Reply-To: <353218.patch.89ab9552e246@nixpkgs.nixlore.dev>
References: <353218@nixpkgs.nixlore.dev> <353218.patch.89ab9552e246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353218#discussion_r1827013613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arouteserver/package.nix b/pkgs/by-name/ar/arouteserver/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pierky/arouteserver/builder.py --replace-fail '"bgpq4"' '"${lib.getExe bgpq4}"'
> +    substituteInPlace tests/static/test_irr_queries_failover.py --replace-fail 'bgpq4 -h' '${lib.getExe bgpq4} -h'
> +
> +    substituteInPlace pierky/arouteserver/config/program.py --replace-fail '"bgpq4"' '"${lib.getExe bgpq4}"'
> +    substituteInPlace tests/static/test_cfg_program.py --replace-fail '"bgpq4"' '"${lib.getExe bgpq4}"'

```suggestion
    substituteInPlace tests/static/test_irr_queries_failover.py --replace-fail 'bgpq4 -h' '${lib.getExe bgpq4} -h'

    substituteInPlace pierky/arouteserver/builder.py pierky/arouteserver/config/program.py tests/static/test_cfg_program.py \
      --replace-fail '"bgpq4"' '"${lib.getExe bgpq4}"'
```
