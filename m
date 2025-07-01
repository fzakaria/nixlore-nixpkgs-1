From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Tue, 01 Jul 2025 23:06:51 +0000
Message-ID: <420043.rc2178703265@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2178703265
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,15 +4,82 @@
> [...]
> +            type = lib.types.either lib.types.int lib.types.nonEmptyStr;
> +            default = 75;
> +            description = ''
> +              This is a numeric value in megabytes that tells the audit daemon when to perform a configurable action because the system is running
> +              low on disk space. This should be considered the last chance to do something before running out of disk space. The numeric value for
> +              this parameter should be lower than the number for space_left. You may also append a percent sign (e.g. 1%) to the number to have
> +              the audit daemon calculate the number based on the disk partition size.
> +            '';

> should be lower than the number for space_left

The description is self-referential here.
