From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/earlyoom: fix desktop notification and add tests
Date: Wed, 22 Jan 2025 00:24:48 +0000
Message-ID: <375649.rc1924525470@nixpkgs.nixlore.dev>
In-Reply-To: <375649.rc1924473064@nixpkgs.nixlore.dev>
References: <375649@nixpkgs.nixlore.dev> <375649.rc1924473064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375649#discussion_r1924525470
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -178,6 +178,11 @@ in
>        # from /etc/default/earlyoom.
>        serviceConfig.EnvironmentFile = "";
>  
> +      # Workaround: Upstream DynamicUser=true prevents notifications being sent to D-Bus.
> +      # - earlyoom: https://github.com/NixOS/nixpkgs/issues/374959
> +      # - systemd: https://github.com/systemd/systemd/issues/22737
> +      serviceConfig.DynamicUser = mkDefault (!cfg.enableNotifications);

Updated.
