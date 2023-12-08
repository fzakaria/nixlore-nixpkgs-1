From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Fri, 08 Dec 2023 05:01:40 +0000
Message-ID: <272610.rc1419928440@nixpkgs.nixlore.dev>
In-Reply-To: <272610.rc1418548197@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev> <272610.rc1418548197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#discussion_r1419928440
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -256,6 +256,24 @@ in
> [...]
> +          type = types.ints.between (-20) 19;
> +          default = 10;
> +        };
> +
> +        ioSchedulingClass = mkOption {
> +          description = lib.mdDoc "IO scheduling class for restic (see ionice(1) for a quick description). Applies to local instances, and remote ones connecting by ssh if set to idle. Only used for `restic backup`, `restic forget` and `restic check` commands.";
> +          type = types.enum [ "idle" "best-effort" "realtime" ];
> +          default = "best-effort";

From https://man7.org/linux/man-pages/man2/ioprio_set.2.html:

> [The best-effort class] is the best-effort scheduling class, which is the default for any process that hasn't set a specific I/O priority.

Same from https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#IOSchedulingClass=:

> Takes one of the strings realtime, best-effort or idle. The kernel's default scheduling class is best-effort at a priority of 4.

That being said, from the `ionice` manual https://www.man7.org/linux/man-pages/man1/ionice.1.html:

> Note that before kernel 2.6.26 a process that has not asked for an I/O priority formally uses "none" as scheduling class, but the I/O scheduler will treat such processes as if it were in the best-effort class. The priority within the best-effort class will be dynamically derived from the CPU nice level of the process: io_priority = (cpu_nice + 20) / 5.

I think we should handle this with have the type of the option be `types.nullOr (types.enum [ "idle" "best-effort" "realtime" ])` and only set the option if it is not null.
