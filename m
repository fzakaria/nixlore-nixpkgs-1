From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Wed, 08 Jan 2025 10:33:24 +0000
Message-ID: <361759.rc1906970305@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1901671512@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1901671512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1906970305
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +      extraConfig = lib.mkOption {
> +        type = lib.types.lines;
> +        default = "";
> +        description = ''
> +          Configuration options that will be written to the configuration file.
> +        '';
> +        example = ''

Ah ok my bad I didn't quite understand your request.

Now is : 

```
services.glpiAgent = {
    enable = true;
    servers = [ "https://server.com" ];
    settings = {
      delaytime = 3600;
      lazy = false;
      "scan-homedirs" = false;
      "scan-profiles" = false;
      html = false;
      "backend-collect-timeout" = 30;
      force = true;
      "no-p2p" = false;
      tasks = [ "inventory" ];
      user = "user";
      password = "pwd";
      timeout = 180;
      "no-httpd" = true;
      logger = "stderr";
      logfacility = "LOG_USER";
      color = false;
      debug = 0;
    };
  };
```
