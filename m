From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artalk: init at 2.8.6
Date: Fri, 17 May 2024 18:11:31 +0000
Message-ID: <308423.rc1605393064@nixpkgs.nixlore.dev>
In-Reply-To: <308423.patch.da28a5ff2a83@nixpkgs.nixlore.dev>
References: <308423@nixpkgs.nixlore.dev> <308423.patch.da28a5ff2a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308423#discussion_r1605393064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/artalk.nix b/nixos/modules/services/web-apps/artalk.nix
> @@ -0,0 +1,131 @@
> [...]
> +              rm /run/artalk/new
> +            ''
> +        );
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Type = "simple";
> +        ExecStart = "${cfg.package}/bin/Artalk server --config ${cfg.configFile} --workdir ${cfg.workdir} --host ${cfg.settings.host} --port ${builtins.toString cfg.settings.port}";

```suggestion
        ExecStart = "${lib.getExe cfg.package} server --config ${cfg.configFile} --workdir ${cfg.workdir} --host ${cfg.settings.host} --port ${builtins.toString cfg.settings.port}";
```
