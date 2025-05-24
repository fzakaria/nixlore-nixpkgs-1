From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: add `package` option
Date: Sat, 24 May 2025 11:11:28 +0000
Message-ID: <407592.rc2105788500@nixpkgs.nixlore.dev>
In-Reply-To: <407592.rc2103127281@nixpkgs.nixlore.dev>
References: <407592@nixpkgs.nixlore.dev> <407592.rc2103127281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407592#discussion_r2105788500
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
> @@ -30,6 +30,22 @@ let
> [...]
> +    };
> +    "${getName pkgs.shadowsocks-rust}" = {
> +      server = "ssserver";
> +    };
> +  };
> +
> +  getServiceUnitName = pkg: "shadowsocks-${pkgTitleMap.${getName cfg.package}}";
> +  getExecCommand = pkg: runMode: commandsMap.${getName cfg.package}.${runMode};

There is `lib.getExe'` for this use case, which allows you to specify the binary name.
