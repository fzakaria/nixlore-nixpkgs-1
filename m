From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: added module
Date: Sun, 06 Oct 2024 13:41:07 +0000
Message-ID: <327137.rc1789092283@nixpkgs.nixlore.dev>
In-Reply-To: <327137.patch.5ec4e655d602@nixpkgs.nixlore.dev>
References: <327137@nixpkgs.nixlore.dev> <327137.patch.5ec4e655d602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327137#discussion_r1789092283
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mindustry.nix b/nixos/modules/misc/mindustry.nix
> @@ -0,0 +1,41 @@
> [...]
> +    systemd.services.mindustry = {
> +      enable = true;
> +      description = "Mindustry server";
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.mindustry-server}/bin/mindustry-server host";
> +        ExecStop = "pkill server-release.jar";
> +      };

This would make the service run as root, I'd suggest at least enabling `DynamicUser`:

```suggestion
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.mindustry-server}/bin/mindustry-server host";
        ExecStop = "pkill server-release.jar";
        DynamicUser = true;
      };
```
