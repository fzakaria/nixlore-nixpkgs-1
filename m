From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Fri, 07 Mar 2025 13:02:22 +0000
Message-ID: <387625.rc1985027040@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984040233@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984040233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1985027040
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +        let
> +          sudo_doas =
> +            if config.security.doas.enable == true then "${pkgs.doas}/bin/doas" else "${pkgs.sudo}/bin/sudo";
> +        in
> +        {
> +          crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {
> +            description = "Update the crowdsec hub index";
> +            path = [ cscli ];

Oh ok, I dit not know that, I'm not a Nix expert (yet?) thanks a lot for the improvement !!
