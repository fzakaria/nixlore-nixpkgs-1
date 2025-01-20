From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Mon, 20 Jan 2025 01:16:03 +0000
Message-ID: <373042.c2601135191@nixpkgs.nixlore.dev>
In-Reply-To: <373042@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#issuecomment-2601135191
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great news! I [received a greenlight](https://github.com/rustic-rs/rustic/issues/1403) from `rustic` maintainers to upstream prometheus pushgateway support; so I'll be able to remove all that part from the PR.

Here is my current plan for the future of this PR, please advise (even if you think it's good, just a :+1: helps a lot in making sure I'm going the right way) :)


1. Rework the `backups` set to not be attrsOf (sum type), and instead be `backups.files = attrsOf submodule; backup.postgres = attrsOf submodule; backup.command = attrsOf submodule`. This will allow to define them in terms of one another (esp. if we ever get a mysql/mariadb backup option that'd literally be an alias for command with a predefined command), and the sum type doesn't actually bring much value but does add complexity.
2. Add to the common backup options a `runAs` and a `credentialsProfile` option, that'd get loaded by systemd credentials and passed as an additional `-P` argument. `runAs` runs the systemd service as this user.
3. `credentialsProfile` is always mandatory, unless `backups.credentialsProfile` is set, in which case it gets automatically used. This is to discourage people from having their credentials in the nix store 
4. For files backups, `runAs` defaults to root
5. For command backups, `runAs` is mandatory
6. For postgres backups, `runAs` defaults to `rustic-postgres-ro`, which gets `pg_read_all_data` permissions on the postgres databases (I'll test this role on my database and confirm bit-perfect equivalence with a backup made with `postgres`; if it's not I'll just keep `postgres` for now). Use [the database postStart option](https://nixos.org/manual/nixos/unstable/#module-services-postgres-initializing-extra-permissions-superuser-post-start)
7. Remove all the prometheus support code, as it should be upstream in `rustic` hopefully soon (I'll wait for it to land before updating this PR, so we'll have to wait a bit before landing it)
