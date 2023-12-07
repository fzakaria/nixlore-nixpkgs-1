From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Thu, 07 Dec 2023 08:22:46 +0000
Message-ID: <272610.rc1418551281@nixpkgs.nixlore.dev>
In-Reply-To: <272610.patch.d190ecd3a07f@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev> <272610.patch.d190ecd3a07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#discussion_r1418551281
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -296,9 +314,21 @@ in
> [...]
> +                  "best-effort" = 2;
> +                  "realtime" = 1;
> +                }.${backup.ioSchedulingClass};
> +              in
> +                ''${pkgs.util-linux}/bin/ionice -t ''
> +                + '' -c ${toString ioniceClass} ''
> +                + '' ${optionalString (backup.ioPriority != null) "-n ${toString backup.ioPriority}"} ''
> +                + '' ${optionalString (backup.niceness >= 1) "${pkgs.coreutils}/bin/nice -n ${toString backup.niceness}"} '';

Regarding `backup.niceness >= 1`: Why only allow a positive niceness, when even setting the right restrictions within the option's type. No, I would also expect a negative niceness to work, i.e., when the backup's CPU priority is low.
