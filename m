From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/teeworlds: add option `environmentFile` for injecting secrets
Date: Tue, 10 Sep 2024 07:45:30 +0000
Message-ID: <334590.rc1751436703@nixpkgs.nixlore.dev>
In-Reply-To: <334590.patch.a719f91a85a2@nixpkgs.nixlore.dev>
References: <334590@nixpkgs.nixlore.dev> <334590.patch.a719f91a85a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334590#discussion_r1751436703
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
> @@ -383,7 +410,15 @@ in
> [...]
> +        RuntimeDirectoryMode = "0700";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStartPre = ''
> +          ${pkgs.envsubst}/bin/envsubst \
> +            -i ${teeworldsConf} \
> +            -o /run/teeworlds/teeworlds.yaml
> +        '';
> +        ExecStart = "${cfg.package}/bin/teeworlds_srv -f /run/teeworlds/teeworlds.yaml";

While unrelated to the actual PR, maybe we can use `lib.getExe` here:
```suggestion
        ExecStart = "${lib.getExe cfg.package} -f /run/teeworlds/teeworlds.yaml";
```
