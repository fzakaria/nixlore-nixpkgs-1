From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Thu, 10 Jul 2025 08:32:37 +0000
Message-ID: <387625.rc2196990687@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984038172@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984038172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r2196990687
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +      };
> +      systemd.services =
> +        let
> +          sudo_doas =
> +            if config.security.doas.enable == true then "${pkgs.doas}/bin/doas" else "${pkgs.sudo}/bin/sudo";
> +        in
> +        {
> +          crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {

Sorry yes I missed the timer definition above. Making it configurable with daily being the default would be best :slightly_smiling_face:
