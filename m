From: "yonghan" <yonghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/zerotierone: Update Zerotier's Nix module to include to ability to define local.conf in Nix
Date: Tue, 19 Dec 2023 11:23:02 +0000
Message-ID: <275095.rc1431275761@nixpkgs.nixlore.dev>
In-Reply-To: <275095.rc1431137470@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev> <275095.rc1431137470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095#discussion_r1431275761
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -45,7 +60,18 @@ in
> [...]
> +        if [ -L "${localConfFilePath}" ]
> +        then
> +          rm ${localConfFilePath}
> +        elif [ -f "${localConfFilePath}" ]
> +        then
> +          mv ${localConfFilePath} ${localConfFilePath}.bak
> +        fi
> +      '' + optionalString (cfg.localConf != null) ''

Fixed
