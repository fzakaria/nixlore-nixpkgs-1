From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Sun, 01 Dec 2024 20:44:07 +0000
Message-ID: <360835.rc1865009921@nixpkgs.nixlore.dev>
In-Reply-To: <360835.patch.6e1b99d52d03@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.patch.6e1b99d52d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1865009921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huawei-solar/default.nix b/pkgs/development/python-modules/huawei-solar/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +            rev = "refs/tags/v${version}";
> +            hash = "sha256-ScqxDO0hif8p3C6+vvm7FgSEQjCXBwUPOc7Y/3OfkoI=";
> +          };
> +        });
> +      }
> +    );
> +  };
> +

Package overrides are not supported in the python package set as that will introduce multiple versions of a package into the PYTHONPATH that will only ever use the one that appears first.

That being said, the home-assistant python package set also pins 3.6.9, so you can safely drop this override and set `meta.broken = lib.versionAtLeast pymodbus "3.7.0"`.
