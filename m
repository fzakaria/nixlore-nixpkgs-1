From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/zerotierone: Update Zerotier's Nix module to include to ability to define local.conf in Nix
Date: Mon, 18 Dec 2023 20:33:47 +0000
Message-ID: <275095.rc1430619160@nixpkgs.nixlore.dev>
In-Reply-To: <275095.patch.bc39b8f81d40@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev> <275095.patch.bc39b8f81d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095#discussion_r1430619160
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -29,6 +31,19 @@ in
> [...]
> +      Configuration to be written to the zerotier JSON-based local.conf.
> +      The configuration will be symlinked to /var/lib/zerotier-one/local.conf at build time.
> +      To understand the configuration format, refer to https://docs.zerotier.com/config/#local-configuration-options.
> +      '';
> +    example = {
> +      settings.allowTcpFallbackRelay = false;
> +    };
> +    type = types.attrs;

Actually I think it would be better to make the default `null`, the type `nullOr attrs`, and don't touch the file in `/var/lib` unless `localConf` is not null. This way nothing changes unless the option is set.
