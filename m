From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: added module
Date: Sun, 06 Oct 2024 13:44:43 +0000
Message-ID: <327137.rc1789093669@nixpkgs.nixlore.dev>
In-Reply-To: <327137.patch.5ec4e655d602@nixpkgs.nixlore.dev>
References: <327137@nixpkgs.nixlore.dev> <327137.patch.5ec4e655d602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327137#discussion_r1789093669
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mindustry.nix b/nixos/modules/misc/mindustry.nix
> @@ -0,0 +1,41 @@
> [...]
> +      enable = true;
> +      description = "Mindustry server";
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.mindustry-server}/bin/mindustry-server host";
> +        ExecStop = "pkill server-release.jar";
> +      };
> +      wantedBy = ["network.target"];

Usually, applications are started when systemd reaches `multi-user.target`, unless the application is actually needed to set up networking (i.e. a VPN server/client). In this case we can add an `after` dependency to make sure the application starts, once `network.target` is active.


```suggestion
      wantedBy = ["multi-user.target"];
      after = ["network.target"];
```
