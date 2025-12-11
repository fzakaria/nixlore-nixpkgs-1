From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Thu, 11 Dec 2025 06:23:42 +0000
Message-ID: <394621.rc2609331916@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2609331916
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,223 @@
> [...]
> +      ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        StateDirectory = "spliit";
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "always";
> +        LoadCredential = lib.optional (cfg.environmentFile != null) "${cfg.environmentFile}";

```suggestion
        EnvironmentFile = cfg.environmentFile;
```
