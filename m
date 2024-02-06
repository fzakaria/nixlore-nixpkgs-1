From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/opsdroid: init
Date: Tue, 06 Feb 2024 13:08:32 +0000
Message-ID: <274848.rc1479753448@nixpkgs.nixlore.dev>
In-Reply-To: <274848.patch.1be521226e3c@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev> <274848.patch.1be521226e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848#discussion_r1479753448
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opsdroid.nix b/nixos/modules/services/networking/opsdroid.nix
> @@ -0,0 +1,56 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.opsdroid = {
> +      description = "opsdroid - a general chat bot framework written in Python";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      preStart = ''
> +        umask 0077

I wonder, whether setting the umask on `serviceConfig` would yield the same result.
