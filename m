From: "pete-murphy" <pete-murphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Tue, 17 Dec 2024 14:22:56 +0000
Message-ID: <341421.c2548595991@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2548595991
X-GitHub-Login: pete-murphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like I've ended up with the "fake" `pg_config` on my `PATH`:
```
❯ pg_config --help
The real pg_config can be found in the -dev output.

❯ which pg_config
/run/current-system/sw/bin/pg_config

❯ echo $PATH
/Users/pete/.nix-profile/bin:/etc/profiles/per-user/pete/bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/usr/sbin:/bin:/sbin:/Users/pete/.zsh/plugins/zsh-abbr:/Applications/Visual Studio Code.app/Contents/Resources/app/bin:/Users/pete/.local/bin:/Users/pete/.ghcup/bin
```
I can't tell if that's expected after these changes, or if I've somehow messed things up on my end. I came across this when trying to `cabal build postgresql-simple` which fails when looking for `pg_config` (despite `cabal exec -- which pg_config` showing the same path as above)
```
❯ cabal build postgresql-simple
Build profile: -w ghc-9.10.1 -O1
In order, the following will be built (use -v for more details):
 - postgresql-libpq-configure-0.11 (lib:postgresql-libpq-configure) (requires build)
 - postgresql-libpq-0.11.0.0 (lib) (requires build)
 - postgresql-simple-0.7.0.0 (lib) (requires build)
Starting     postgresql-libpq-configure-0.11 (all, legacy fallback: build-type is Configure)

Failed to build postgresql-libpq-configure-0.11. The failure occurred during
the configure step.
Build log (
/Users/pete/.cabal/logs/ghc-9.10.1/pstgrsql-lbpq-cnfgr-0.11-df7505a0.log ):
Configuring postgresql-libpq-configure-0.11...
configure: WARNING: unrecognized options: --with-compiler
checking for gcc... /usr/bin/gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether /usr/bin/gcc accepts -g... yes
checking for /usr/bin/gcc option to enable C11 features... none needed
checking for a sed that does not truncate output... /usr/bin/sed
checking for pkg-config... no
checking for gawk... no
checking for mawk... no
checking for nawk... no
checking for awk... awk
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for pkg-config... no
checking for the pg_config program...
configure: error: Library requirements (PostgreSQL) not met.
Error: [Cabal-7125]
Failed to build postgresql-libpq-configure-0.11 (which is required by postgresql-simple-0.7.0.0). See the build log above for details.
```
