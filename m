From: "wellWINeo" <wellWINeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: add `package` option
Date: Thu, 22 May 2025 19:08:32 +0000
Message-ID: <407592.rc2103234159@nixpkgs.nixlore.dev>
In-Reply-To: <407592.rc2103127281@nixpkgs.nixlore.dev>
References: <407592@nixpkgs.nixlore.dev> <407592.rc2103127281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407592#discussion_r2103234159
X-GitHub-Login: wellWINeo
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

I found `lib.getExe`, but shadowsocks-libev and shadowsocks-rust provides multiple binaries (without `mainProgram`). Also i have plans to add the ability to use other binaries in the future (e.g. ss-local)
