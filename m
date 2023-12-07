From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Thu, 07 Dec 2023 08:26:09 +0000
Message-ID: <272610.rc1418555017@nixpkgs.nixlore.dev>
In-Reply-To: <272610.patch.d190ecd3a07f@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev> <272610.patch.d190ecd3a07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#discussion_r1418555017
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -256,6 +256,24 @@ in
> [...]
> +          description = lib.mdDoc "IO scheduling class for restic (see ionice(1) for a quick description). Applies to local instances, and remote ones connecting by ssh if set to idle. Only used for `restic backup`, `restic forget` and `restic check` commands.";
> +          type = types.enum [ "idle" "best-effort" "realtime" ];
> +          default = "best-effort";
> +        };
> +
> +        ioPriority = mkOption {
> +          description = lib.mdDoc "IO scheduling priority for restic (see ionice(1) for a quick description). If null, the value is derived from (niceness + 20) / 5. Only used for `restic backup`, `restic forget` and `restic check` commands.";
> +          type = types.nullOr (types.ints.between 0 7);

[ionice(1)](https://linux.die.net/man/1/ionice) states that the "idle" schedule class does not take a priority argument, and only "best effort" and "real time" expect an int within 0-7. Thus, either reflect this restriction with a check or at least add it to the description.
