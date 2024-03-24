From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herbstluftwm: fix unable to be started
Date: Sun, 24 Mar 2024 20:45:43 +0000
Message-ID: <271198.rc1536907992@nixpkgs.nixlore.dev>
In-Reply-To: <271198.patch.19a7523965da@nixpkgs.nixlore.dev>
References: <271198@nixpkgs.nixlore.dev> <271198.patch.19a7523965da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271198#discussion_r1536907992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
> @@ -33,7 +33,10 @@ in
>              (cfg.configFile != null)
>              ''-c "${cfg.configFile}"''
>              ;
> -        in "${cfg.package}/bin/herbstluftwm ${configFileClause} &";
> +        in ''
> +          ${cfg.package}/bin/herbstluftwm ${configFileClause} &
> +          waitPID=$!
> +          '';

```suggestion
        '';
```
otherwise the indentation will be off.
