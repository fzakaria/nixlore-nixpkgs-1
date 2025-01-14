From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Tue, 14 Jan 2025 16:28:18 +0000
Message-ID: <373042.rc1915189352@nixpkgs.nixlore.dev>
In-Reply-To: <373042.patch.a62ecf96eaf5@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.patch.a62ecf96eaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1915189352
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +  commonOpts =
> +    v:
> +    if v ? files then
> +      v.files
> +    else if v ? command then
> +      v.command
> +    else if v ? postgres then
> +      v.postgres

The integration with PostgreSQL seems overly specific. Nixpkgs has 20+ database packages; should this module grow to include them all? To me, it would make more sense for the operator to compose this module with the existing `postgresqlBackup` module. The latter would dump the databases on a schedule, then this one would back them up. Wdyt?
