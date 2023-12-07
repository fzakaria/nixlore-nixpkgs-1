From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Thu, 07 Dec 2023 08:20:26 +0000
Message-ID: <272610.rc1418548986@nixpkgs.nixlore.dev>
In-Reply-To: <272610.patch.d190ecd3a07f@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev> <272610.patch.d190ecd3a07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#discussion_r1418548986
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -256,6 +256,24 @@ in
> [...]
> +        ioSchedulingClass = mkOption {
> +          description = lib.mdDoc "IO scheduling class for restic (see ionice(1) for a quick description). Applies to local instances, and remote ones connecting by ssh if set to idle. Only used for `restic backup`, `restic forget` and `restic check` commands.";
> +          type = types.enum [ "idle" "best-effort" "realtime" ];
> +          default = "best-effort";
> +        };
> +
> +        ioPriority = mkOption {
> +          description = lib.mdDoc "IO scheduling priority for restic (see ionice(1) for a quick description). If null, the value is derived from (niceness + 20) / 5. Only used for `restic backup`, `restic forget` and `restic check` commands.";

Might be nitpicking, but could you please align the description's width similar to those of the other options?
