From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zwave-js-ui: init at 9.27.8; nixos/zwave-js-ui: init module
Date: Mon, 13 Jan 2025 01:28:08 +0000
Message-ID: <336623.rc1912590272@nixpkgs.nixlore.dev>
In-Reply-To: <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev> <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623#discussion_r1912590272
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
> @@ -0,0 +1,86 @@
> [...]
> +    mkOption
> +    types
> +    ;
> +  cfg = config.services.zwave-js-ui;
> +in
> +{
> +  options.services.zwave-js-ui = {
> +    enable = mkEnableOption "zwave-js-ui";

```suggestion
    enable = mkEnableOption "zwave-js-ui";
    
    package = mkPackageOption pkgs "zwave-js-ui" { };
```

Create the package option and reference `cfg.package` instead of `pkgs.zwave-js-ui`. Also, a blank line between options helps to visually recognize where it starts and ends.
