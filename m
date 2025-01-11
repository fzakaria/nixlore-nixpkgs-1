From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.frigate: 5.3.0 -> 5.6.0
Date: Sat, 11 Jan 2025 16:34:34 +0000
Message-ID: <371866.rc1912084722@nixpkgs.nixlore.dev>
In-Reply-To: <371866.patch.02599cffa667@nixpkgs.nixlore.dev>
References: <371866@nixpkgs.nixlore.dev> <371866.patch.02599cffa667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371866#discussion_r1912084722
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hass-web-proxy-lib/default.nix b/pkgs/development/python-modules/hass-web-proxy-lib/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "dermotduffy";
> +    repo = "hass-web-proxy-lib";
> +    rev = "f96dfdec6e24275dc83b462a3471d89509f3d42a";
> +    sha256 = "sha256-RJ7XUkgutgnbwZnmV7jtt+Hit7ZM/08hNZWTTEARlNc=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +

Have you tried enabling the test suite? I think this library can only work on the same python version as home-assistant, because it requires `(toPythonModule home-assistant)` as a test dependency.
