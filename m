From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Fri, 28 Mar 2025 19:36:24 +0000
Message-ID: <392837.rc2019236710@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2019181512@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2019181512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2019236710
X-GitHub-Login: drakon64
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

I'm pretty sure you can use COSMIC Greeter with other DE's, I've used it with GNOME
