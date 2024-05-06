From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: ReadWriteDirectories -> ReadWritePaths
Date: Mon, 06 May 2024 18:13:09 +0000
Message-ID: <309424.rc1591384218@nixpkgs.nixlore.dev>
In-Reply-To: <309424.patch.9d7a729277d7@nixpkgs.nixlore.dev>
References: <309424@nixpkgs.nixlore.dev> <309424.patch.9d7a729277d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309424#discussion_r1591384218
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -360,14 +360,15 @@ in
> [...]
>          # If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
>          ExecStart = [ "" ''${cfg.package}/bin/caddy run ${runOptions} ${optionalString cfg.resume "--resume"}'' ];
>          # Validating the configuration before applying it ensures we’ll get a proper error that will be reported when switching to the configuration
>          ExecReload = [ "" ''${cfg.package}/bin/caddy reload ${runOptions} --force'' ];
>          User = cfg.user;
>          Group = cfg.group;
> -        ReadWriteDirectories = cfg.dataDir;
> +        ReadWritePaths = [ cfg.dataDir ];

```suggestion
        ReadWritePaths = cfg.dataDir;
```

Why did you make this a list?
