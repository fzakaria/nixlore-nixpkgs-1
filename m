From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: ReadWriteDirectories -> ReadWritePaths
Date: Mon, 06 May 2024 18:13:50 +0000
Message-ID: <309424.rc1591384812@nixpkgs.nixlore.dev>
In-Reply-To: <309424.patch.9d7a729277d7@nixpkgs.nixlore.dev>
References: <309424@nixpkgs.nixlore.dev> <309424.patch.9d7a729277d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309424#discussion_r1591384812
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -170,7 +170,7 @@ in {
>          PrivateDevices = true;
>          ProtectHome = true;
>          ProtectSystem = "full";
> -        ReadWriteDirectories = cfg.dataDir;
> +        ReadWritePaths = [ cfg.dataDir ];

```suggestion
        ReadWritePaths = cfg.dataDir;
```

Same as above.
