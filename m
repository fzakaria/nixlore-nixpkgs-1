From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: init at 4.0.2
Date: Thu, 18 Jul 2024 18:56:31 +0000
Message-ID: <328205.rc1683341758@nixpkgs.nixlore.dev>
In-Reply-To: <328205.patch.0fb7268b9bc3@nixpkgs.nixlore.dev>
References: <328205@nixpkgs.nixlore.dev> <328205.patch.0fb7268b9bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328205#discussion_r1683341758
X-GitHub-Login: gador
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

Do we need ` wants = [ "network-online.target" ];`? 
Isn't network available anyway and doesn't need to be explicitly started?
