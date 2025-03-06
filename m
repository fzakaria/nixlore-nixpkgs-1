From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Thu, 06 Mar 2025 20:58:34 +0000
Message-ID: <387625.rc1984040233@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984040233
X-GitHub-Login: 06kellyjac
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

Added to the path but then used directly in `ExecStart` below via `${cscli}/bin/cscli`

Also (excluding cases of `writeScriptBin` it's best to use `lib.getExe yourpkg` or `lib.getExe' yourpkg "specifictool"` since it should continue to work if binaries are moved into different outputs
