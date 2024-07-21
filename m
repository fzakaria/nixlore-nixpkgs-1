From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sun, 21 Jul 2024 12:31:46 +0000
Message-ID: <328582.rc1685728994@nixpkgs.nixlore.dev>
In-Reply-To: <328582.rc1685355841@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.rc1685355841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685728994
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
> @@ -0,0 +1,102 @@
> [...]
> +    #   find /nix/store/###-bootstrap-archive -type f | xargs stat | grep -E 'Access: 2|File:' | paste -d ' ' - - | awk '{ print $4 " " $5 " " $6 " " $2 }' | sort -n > atimes
> +    # - manually identify the point where files have no longer been accessed after the patching phase
> +    # - use your favorite text editor to snip out the time column, the /nix/store/###-bootstrap-archive/ prefix, and the files that have not been used during bootstrap
> +    # - turn off atime if it was off before since it will degrade performance
> +    # - manually remove bin/strings from the list, since it will be used only during bootstrap
> +    # - manually remove all files under include and lib/clang/*/include from the list in order to improve forward compatibility (and since they are very small)
> +    # - plop it here
> +  ) "xargs rm -f <${./bootstrap-tools-spurious.txt}";

this is more or less what i did on darwin then added back the clang header files.
```sh
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p nix sqlite --pure
set -eou pipefail

# TODO:  modify some file to trigger a tool rebuild or delete the patched
# tools from nix store

# this at least will trigger a rebuild using new tools on darwin
nix-build -A freshBootstrapTools.test-pkgs.stdenv

# create a reference file with a timestamp 1 second greater than the
# registration time for the derivation
name="bootstrap-archive"
touch  reference --date=@$((
  1 +
  $(sqlite3 -readonly /nix/var/nix/db/db.sqlite  <<SQL
select
  registrationTime
from
  ValidPaths
where
  path glob '*$name*'
order by
  registrationTime desc
limit 1
SQL
)))

# list all files in the bootstrap-archive accessed after the reference
# file
find $(sqlite3 -readonly /nix/var/nix/db/db.sqlite  <<SQL
select
  path
from
  ValidPaths
where
  path glob '*$name*'
order by
  registrationTime desc
limit 1
SQL
) -type f -anewer reference

```
dtrace could be nice, i haven't used it much tho seems like would need to find the different syscalls which open files (open, openat, etc) and then hope they are using absolute paths.

anyway, i agree this is not terribly important for this PR. the bootstrap size is already trimmed down from 1G+ to whatever, 200ish M and 40ish M compressed. seems like the fruit's been picked.
