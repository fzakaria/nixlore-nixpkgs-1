From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 10 Jan 2025 13:02:19 +0000
Message-ID: <361759.rc1910349818@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1910342790@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1910342790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1910349818
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,86 @@
> [...]
> +  options = {
> +    services.glpiAgent = {
> +      enable = lib.mkEnableOption "GLPI Agent";
> +
> +      package = lib.mkPackageOption pkgs "glpi-agent" { };
> +
> +      settings = lib.mkOption {
> +        type = settingsType;

settingsType seems more relevant to me compared to GLPI but I could be wrong.
https://glpi-agent.readthedocs.io/en/latest/configuration.html#parameter-syntax
```

services.glpiAgent = {
    enable = true;
    settings = {
      server = [ "https://server.com" ];
      delaytime = 3600;
      lazy = false;
      "scan-homedirs" = false;
      "scan-profiles" = false;
      html = false;
      "backend-collect-timeout" = 30;
      force = true;
      "no-p2p" = false;
      tasks = [ "inventory" ];
      user = "USER";
      password = "PWD";
      timeout = 180;
      "no-httpd" = true;
      logger = [ "stderr" ];
      logfacility = "LOG_USER";
      color = false;
      debug = 0;
    };
  };
```
