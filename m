From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Tue, 09 Jul 2024 20:08:31 +0000
Message-ID: <318727.rc1671176289@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1671154513@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1671154513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1671176289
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

this is old. oops!
