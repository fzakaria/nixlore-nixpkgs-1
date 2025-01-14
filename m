From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rustic: init module
Date: Tue, 14 Jan 2025 16:17:37 +0000
Message-ID: <372935.rc1915161654@nixpkgs.nixlore.dev>
In-Reply-To: <372935.patch.619f94bf5ee6@nixpkgs.nixlore.dev>
References: <372935@nixpkgs.nixlore.dev> <372935.patch.619f94bf5ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372935#discussion_r1915161654
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,444 @@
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
