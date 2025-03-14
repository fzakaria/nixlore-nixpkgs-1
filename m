From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 18:09:10 +0000
Message-ID: <372979.rc1996046281@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.5e43294735d2@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.5e43294735d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1996046281
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -332,6 +341,11 @@ in
>        # Custom options from `extraConfig`, to override generated options
>        ${cfg.extraConfig}
>  
> +      ${lib.optionalString cfg.systemd-ssh-proxy.enable ''
> +        # See systemd-ssh-proxy(1)
> +        Include ${config.systemd.package}/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf

https://github.com/systemd/systemd/blob/main/src/ssh-generator/20-systemd-ssh-proxy.conf.in
