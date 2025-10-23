From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pcscd: add package option and reloadTriggers
Date: Thu, 23 Oct 2025 16:53:01 +0000
Message-ID: <340570.rc2456045573@nixpkgs.nixlore.dev>
In-Reply-To: <340570.patch.10161deea2f2@nixpkgs.nixlore.dev>
References: <340570@nixpkgs.nixlore.dev> <340570.patch.10161deea2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340570#discussion_r2456045573
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -68,18 +77,19 @@ in
> [...]
>  
>      services.pcscd.plugins = [ pkgs.ccid ];
>  
>      systemd.sockets.pcscd.wantedBy = [ "sockets.target" ];
>  
>      systemd.services.pcscd = {
>        environment.PCSCLITE_HP_DROPDIR = pluginEnv;
> +      reloadTriggers = [ cfgFile ];

This is not working correctly because `cfgFile` is used in `ExecStart`. The unit will automatically restart instead of reloading whenever `cfgFile` changes its hash
