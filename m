From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 18:46:49 +0000
Message-ID: <266270.c1806255219@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1806255219
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about making `ensureDBOwnerhip` a list, and asserting that there is no overlap across users?

Since a postgres DB can have only one owner, this would also be an opportunity to instead have `ensureDatabases.ensureOwner = "user";`. (Except `ensureDatabases` is a list of strings.)

Which leads to the next point: Is it worth (re-)thinking how it should look like to ensure preconditions for postgres in nixos? Ensure preconditions for databases in nixos? Ensure preconditions in nixos?

> This would make the migration easier for users that _do_ have a different DB name and DB owner (one example I've seen multiple times, including in my own config, is having `gitea` use the `git` user to make the SSH address "prettier").

IMO having a system user be the owner of the database with same name is standardized enough, that I'd consider it default. Even to the point that having a different configuration could be considered a security yellow-flag, because that's what `GRANT` is for. Thinking about it, that actually validates `ensureDBOwnership` being a boolean.

But to address the elephant (haha, postgres, get it?), I think we should:

- put most of the existing `ensure*` infrastructure on the legacy track
- start with the "escape hatch" (except it's the DSL foundation)
  - IMO that means:
    - define an extension point at the base of [systemd.services.postgresql.postStart](https://github.com/NixOS/nixpkgs/blob/85f1ba3e51676fa8cc604a3d863d729026a6b8eb/nixos/modules/services/databases/postgresql.nix#L553-L572)
    - make it powerful enough for even monstrosities like https://gist.github.com/bendlas/9e61b10a25576a7bdbdf3bba7d878932
- continue with exploring a good DSL design (potentially even out-of-tree until stabilized)
  - potentially also look at the broader use case for `ensure` - semantics at NixOS level:
    - `systemd.tmpfiles.rules`, `StateDirectory`, ...
    - `services.mysql` and other schema-bearing DBs
    - Is this a case for extensibility through a lens type (read current state -> decide necessary updates -> write current state)?
- ask users to inform the new DSL design, whenever they need to use the low-level extension point
