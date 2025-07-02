From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Wed, 02 Jul 2025 19:32:12 +0000
Message-ID: <420043.rc2180830509@nixpkgs.nixlore.dev>
In-Reply-To: <420043.rc2180749926@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.rc2180749926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2180830509
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,15 +4,226 @@
> [...]
> +            type = lib.types.either lib.types.int (lib.types.strMatching "[0-9]+%");
> +            default = 75;
> +            description = ''
> +              If the free space in the filesystem containing log_file drops below this value, the audit daemon takes the action specified by
> +              {option}`space_left_action`. If the value of {option}`space_left` is specified as a whole number, it is interpreted as an absolute size in megabytes
> +              (MiB). If the value is specified as a number between 1 and 99 followed by a percentage sign (e.g., 5%), the audit daemon calculates
> +              the absolute size in megabytes based on the size of the filesystem  containing  {option}`log_file`. (E.g., if the filesystem containing
> +              {option}`log_file` is 2 gigabytes in size, and {option}`space_left` is set to 25%, then the audit daemon sets {option}`space_left` to approximately 500 megabytes.

*AAAAA* fixed. You are right, of course. I should be precise here, because imprecise is quickly just plain wrong. I should probably take a break and come back with fresh eyes (and less cruel weather, ideally...). Now that the package changes are merged, there is no real hurry with the module either, other than just eventually needing this to fix an opensnitch backend.
