From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: init at 6.5
Date: Tue, 03 Dec 2024 21:49:52 +0000
Message-ID: <354732.rc1868411538@nixpkgs.nixlore.dev>
In-Reply-To: <354732.patch.9293bc7d55ae@nixpkgs.nixlore.dev>
References: <354732@nixpkgs.nixlore.dev> <354732.patch.9293bc7d55ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354732#discussion_r1868411538
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
> @@ -0,0 +1,125 @@
> [...]
> +          # Copy new templates into our state directory.
> +          cp -a --update=none ${pkgs.traccar}/templates ${stateDirectory}
> +          test -f '${configFilePath}' && rm -f '${configFilePath}'
> +
> +          # Substitute the configFile from Envvars read from EnvironmentFile
> +          old_umask=$(umask)
> +          umask 0177
> +          ${pkgs.envsubst}/bin/envsubst \

```suggestion
          ${lib.getExe pkgs.envsubst} \
```
