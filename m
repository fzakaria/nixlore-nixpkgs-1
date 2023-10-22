From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minimal-bootstrap: handle `NIX_BUILD_CORES=0`
Date: Sun, 22 Oct 2023 10:55:35 +0000
Message-ID: <262717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262717
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When built with default Nix options, `cores` is 0, meaning auto. The stdenv guesses the "correct" core count:

https://github.com/NixOS/nixpkgs/blob/6b51d202eaa7c0bd83f5a6cb47c298ffb0638f9f/pkgs/stdenv/generic/setup.sh#L809-L814

minimal-bootstrap just makes `make` fail. Here the build of `bzip2` for example:
```
$ nix build github:NixOS/nixpkgs/6b51d202eaa7c0bd83f5a6cb47c298ffb0638f9f#minimal-bootstrap.bzip2 --system i686-linux -L --option cores 0
bzip2> + tar xzf /nix/store/slpdqm3wlhwbkzyijjz3xpifa219ac0x-bzip2-1.0.8.tar.gz
bzip2> + cd bzip2-1.0.8
bzip2> + make -j 0 'CC=tcc -B /nix/store/lp5rvs36hwjf6b9lnlfk8b7ax6j8lpak-tinycc-musl-unstable-2023-07-10-libs/lib' 'AR=tcc -ar' bzip2 bzip2recover
bzip2> make: the '-j' option requires a positive integer argument
bzip2> Usage: make [options] [target] ...
bzip2> Options:
bzip2>   -b, -m                      Ignored for compatibility.
bzip2>   -B, --always-make           Unconditionally make all targets.
bzip2>   -C DIRECTORY, --directory=DIRECTORY
bzip2>                               Change to DIRECTORY before doing anything.
bzip2>   -d                          Print lots of debugging information.
bzip2>   --debug[=FLAGS]             Print various types of debugging information.
bzip2>   -e, --environment-overrides
bzip2>                               Environment variables override makefiles.
bzip2>   -E STRING, --eval=STRING    Evaluate STRING as a makefile statement.
bzip2>   -f FILE, --file=FILE, --makefile=FILE
bzip2>                               Read FILE as a makefile.
bzip2>   -h, --help                  Print this message and exit.
bzip2>   -i, --ignore-errors         Ignore errors from recipes.
bzip2>   -I DIRECTORY, --include-dir=DIRECTORY
bzip2>                               Search DIRECTORY for included makefiles.
bzip2>   -j [N], --jobs[=N]          Allow N jobs at once; infinite jobs with no arg.
bzip2>   --jobserver-style=STYLE     Select the style of jobserver to use.
bzip2>   -k, --keep-going            Keep going when some targets can't be made.
bzip2>   -l [N], --load-average[=N], --max-load[=N]
bzip2>                               Don't start multiple jobs unless load is below N.
bzip2>   -L, --check-symlink-times   Use the latest mtime between symlinks and target.
bzip2>   -n, --just-print, --dry-run, --recon
bzip2>                               Don't actually run any recipe; just print them.
bzip2>   -o FILE, --old-file=FILE, --assume-old=FILE
bzip2>                               Consider FILE to be very old and don't remake it.
bzip2>   -O[TYPE], --output-sync[=TYPE]
bzip2>                               Synchronize output of parallel jobs by TYPE.
bzip2>   -p, --print-data-base       Print make's internal database.
bzip2>   -q, --question              Run no recipe; exit status says if up to date.
bzip2>   -r, --no-builtin-rules      Disable the built-in implicit rules.
bzip2>   -R, --no-builtin-variables  Disable the built-in variable settings.
bzip2>   --shuffle[={SEED|random|reverse|none}]
bzip2>                               Perform shuffle of prerequisites and goals.
bzip2>   -s, --silent, --quiet       Don't echo recipes.
bzip2>   --no-silent                 Echo recipes (disable --silent mode).
bzip2>   -S, --no-keep-going, --stop
bzip2>                               Turns off -k.
bzip2>   -t, --touch                 Touch targets instead of remaking them.
bzip2>   --trace                     Print tracing information.
bzip2>   -v, --version               Print the version number of make and exit.
bzip2>   -w, --print-directory       Print the current directory.
bzip2>   --no-print-directory        Turn off -w, even if it was turned on implicitly.
bzip2>   -W FILE, --what-if=FILE, --new-file=FILE, --assume-new=FILE
bzip2>                               Consider FILE to be infinitely new.
bzip2>   --warn-undefined-variables  Warn when an undefined variable is referenced.
bzip2> This program built for i686-unknown-linux-gnu
bzip2> Report bugs to <bug-make@gnu.org>
```
### Notify maintainers

@emilytrau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262717
