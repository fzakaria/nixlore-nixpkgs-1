From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Wed, 02 Jul 2025 18:52:06 +0000
Message-ID: <420043.rc2180769688@nixpkgs.nixlore.dev>
In-Reply-To: <420043.rc2180748105@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.rc2180748105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2180769688
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,15 +4,226 @@
> [...]
> +          # space_left needs to be larger than admin_space_left, yet they default to be the same if left open.
> +          space_left = lib.mkOption {
> +            type = lib.types.either lib.types.int (lib.types.strMatching "[0-9]+%");
> +            default = 75;
> +            description = ''
> +              If the free space in the filesystem containing log_file drops below this value, the audit daemon takes the action specified by
> +              {option}`space_left_action`. If the value of {option}`space_left` is specified as a whole number, it is interpreted as an absolute size in megabytes
> +              (MiB). If the value is specified as a number between 1 and 99 followed by a percentage sign (e.g., 5%), the audit daemon calculates

MiB is what is in the man pages. I will open an issue upstream and ask for clarification.
