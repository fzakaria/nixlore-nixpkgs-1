From: "wellWINeo" <wellWINeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: add `package` option
Date: Sat, 24 May 2025 18:04:53 +0000
Message-ID: <407592.rc2105896464@nixpkgs.nixlore.dev>
In-Reply-To: <407592.rc2103127281@nixpkgs.nixlore.dev>
References: <407592@nixpkgs.nixlore.dev> <407592.rc2103127281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407592#discussion_r2105896464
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

Thank you for the observation. But in any case a conversion table will be needed, because different packages have different binary names (libev -> ss-server, rust -> ssserver). Anyway module relies on knowledge of binaries name, so i doesn't see point in using lib.getExe'. If you think different, i would be happy for your feedback
