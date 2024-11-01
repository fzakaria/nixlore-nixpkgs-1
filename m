From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 13:11:56 +0000
Message-ID: <332699.rc1825802766@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825802766
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/common.nix b/nixos/modules/services/libeufin/common.nix
> @@ -11,8 +11,7 @@ libeufinComponent:
>      enable = lib.mkEnableOption "libeufin core banking system and web interface";
>      package = lib.mkPackageOption pkgs "libeufin" { };
>      debug = lib.mkEnableOption "debug logging";
> -    # TODO: find a better way to
> -    openFirewall = lib.mkEnableOption "Open ports in the firewall";
> +    openFirewall = lib.mkEnableOption "whether to open ports in the firewall";

Sorry, I don't think I was clear enough with this one. `mkEnableOption` is a bit confusing, because it adds your string in the middle of a `Whether to enable ...` block

https://github.com/NixOS/nixpkgs/blob/e9e2212a0715e5aa36fdbfb14f80b5a4508cf3c8/lib/options.nix#L91-L105

It needs to either be reworded, overwritten with `lib.mkEnableOption "" // { description = "..."; }` or just use a normal `lib.mkOption`.
