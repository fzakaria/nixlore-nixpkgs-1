From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Tue, 09 Jul 2024 19:59:20 +0000
Message-ID: <318727.rc1671154513@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1671154513
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -162,30 +203,35 @@ in
> [...]
>            RestrictSUIDSGID = true;
> +          NoNewPrivileges = true;
>            MemoryDenyWriteExecute = true;
>            SystemCallArchitectures = "native";
>            RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" ];
>          };
> +        dataDir = if (!builtins.isNull cfg.dataDir) then cfg.dataDir else "${seafRoot}/data";
> +        optionalDataDir = lib.lists.optional (!builtins.isNull cfg.dataDir) cfg.dataDir;

i feel like i'm missing something here. is there a reason this logic is required? it seems odd to have `"${seafRoot}/data"` as an implicit fallback (as in defined here and in the `defaultText` of cfg.dataDir, but is not the *typed* `default`). i'd much rather see that and optionalDataDir become something like `lib.optional (cfg.dataDir != "${seafRoot}/data") cfg.dataDir` -- which i'm *pretty* sure would have the same effect?

and on the topic of optionalDataDir: why is `"${seafRoot}/data"` never added there? doesn't the services need it be mounted and have rw access just as much as any other user-set directory?
