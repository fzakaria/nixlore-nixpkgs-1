From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: initial cleanup for 24.11
Date: Sat, 05 Oct 2024 00:56:05 +0000
Message-ID: <346059.rc1788453161@nixpkgs.nixlore.dev>
In-Reply-To: <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
References: <346059@nixpkgs.nixlore.dev> <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346059#discussion_r1788453161
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -572,41 +580,34 @@
> [...]
> -- `prometheus-openldap-exporter` was removed since it was unmaintained upstream and had no nixpkgs maintainers.
> +- `xxd` is now provided by the `tinyxxd` package rather than `vim.xxd` to reduce closure size and vulnerability impact. Since it has the same options and semantics as Vim's `xxd` utility, there is no user impact. Vim's `xxd` remains available as the `vim.xxd` package.
> 
> -- `restic` module now has an option for inhibiting system sleep while backups are running, defaulting to off (not inhibiting sleep), available as [`services.restic.backups.<name>.inhibitsSleep`](#opt-services.restic.backups._name_.inhibitsSleep).
> +- `restic` module now has an option for inhibiting system sleep while backups are running, defaulting to off (not inhibiting sleep). Available as [`services.restic.backups.<name>.inhibitsSleep`](#opt-services.restic.backups._name_.inhibitsSleep).
> 
> -- The arguments from [](#opt-services.postgresql.initdbArgs) now get shell-escaped.
> +- The arguments from [services.postgresql.initdbArgs](#opt-services.postgresql.initdbArgs) now get shell-escaped.

Doesn’t the manual generator already handle including the name here? If not, shouldn’t this at least be in backticks?
