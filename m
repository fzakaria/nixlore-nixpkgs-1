From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Fri, 28 Mar 2025 18:57:41 +0000
Message-ID: <392837.rc2019181512@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.307b5c72d7f5@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.307b5c72d7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2019181512
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    services.greetd = {
> +      enable = true;
> +      settings = {
> +        default_session = {
> +          user = "cosmic-greeter";
> +          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe cfg.package}'';

So, this launches the cosmic compositor/desktop, but we are having `services.displayManager.cosmic-greeter` as a standalone option, which could mislead others to think that they can just use it with other DEs or WMs, like how we can use GDM, SDDM, LightDM on basically any compositor. 

I am not sure about making this whole module "public", but rather it would be better as [an internal option](https://github.com/NixOS/nixpkgs/blob/103e262f1eb5bb1f2931260c0933cb095b84a113/nixos/modules/system/boot/uki.nix#L67).
