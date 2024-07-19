From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: init at 4.0.2
Date: Fri, 19 Jul 2024 08:17:00 +0000
Message-ID: <328205.rc1684011169@nixpkgs.nixlore.dev>
In-Reply-To: <328205.rc1683341758@nixpkgs.nixlore.dev>
References: <328205@nixpkgs.nixlore.dev> <328205.rc1683341758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328205#discussion_r1684011169
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ifm.nix b/nixos/modules/services/web-apps/ifm.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.ifm = {
> +      description = "Improved file manager, a single-file web based filemanager";
> +
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];

Don't really know the inner workings of systemd services, so I just copied something that worked for `mealie` :sweat_smile: 
I'll remove it and make some tests
