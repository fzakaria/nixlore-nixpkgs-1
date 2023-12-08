From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Fri, 08 Dec 2023 04:55:49 +0000
Message-ID: <272610.rc1419925411@nixpkgs.nixlore.dev>
In-Reply-To: <272610.rc1418546260@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev> <272610.rc1418546260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#discussion_r1419925411
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -256,6 +256,24 @@ in
>              having to manually specify most options.
>            '';
>          };
> +
> +        niceness = mkOption {
> +          description = lib.mdDoc "Niceness for instances of restic. Also applies to remote ones connecting via ssh when positive. Only used for `restic backup`, `restic forget` and `restic check` commands.";
> +          type = types.ints.between (-20) 19;
> +          default = 10;

From https://man7.org/linux/man-pages/man2/setpriority.2.html:

> The prio argument is a value in the range -20 to 19 (but see NOTES below), with -20 being the highest priority and 19 being the lowest priority.  Attempts to set a priority outside this range are silently clamped to the range.  The default priority is 0; lower values give a process a higher scheduling priority.

I agree we should have 0 as the default, if anything just to be backwards compatible. But isn't it the opposite - a higher value means _less_ CPU priority?
