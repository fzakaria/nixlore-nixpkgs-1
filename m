From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Mon, 03 Feb 2025 15:15:34 +0000
Message-ID: <378105.c2631295262@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2631295262
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked this on

  aarch64-darwin
```
❯ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/afzapn9d41mhkpw475dcaxwrmcz5yr3m-source`
```
```
❯ nix run nixpkgs#nixpkgs-review -- pr 378105
-> Attempting to fetch eval results from GitHub actions
Found eval workflow run, but no comparison artifact in https://github.com/NixOS/nixpkgs/actions/runs/13116075405.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/378105/merge:refs/nixpkgs-review/1
$ git worktree add /Users/zwolin/.cache/nixpkgs-review/pr-378105-2/nixpkgs 5a7ac9a17470de0e90eed6542ab97fb5afd8cae4
Preparing worktree (detached HEAD 5a7ac9a17470)
Updating files: 100% (45958/45958), done.
HEAD is now at 5a7ac9a17470 python312Packages.torchtnt-nightly: init at 2024.8.1 (#378943)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/zwolin/.cache/nixpkgs-review/pr-378105-2/nixpkgs nixpkgs-overlays=/tmp/t
mp7qxshcjs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git checkout 5a00d6632c44c1a1859ec8f60107c3a51e136b1b
Previous HEAD position was 5a7ac9a17470 python312Packages.torchtnt-nightly: init at 2024.8.1 (#378943)
HEAD is now at 5a00d6632c44 Merge 02ad82104309cebe20ff78842905fc74a80094dc into 5a7ac9a17470de0e90eed6542ab97fb5afd8cae4
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/zwolin/.cache/nixpkgs-review/pr-378105-2/nixpkgs nixpkgs-overlays=/tmp/t
mp7qxshcjs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'aarch64-darwin' ---------
1 package added:
leo-lang (init at 2.4.1)

warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/gziz1qscvhsmn0k1q8hj0k00shdss7l9-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/zwolin/.cache/nixpkgs-
review/pr-378105-2/nixpkgs nixpkgs-overlays=/tmp/tmp7qxshcjs' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr local-syst
em aarch64-darwin --argstr nixpkgs-path /Users/zwolin/.cache/nixpkgs-review/pr-378105-2/nixpkgs --argstr nixpkgs-config-path /tmp/tmpkzqpch08.nix --argstr attrs-path /Users/zwolin/.cache/nixpkgs-rev
iew/pr-378105-2/attrs.nix
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Added local dependency to program `inner_1.aleo` at path `/private/tmp/nix-build-leo-lang-2.4.1
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Added local dependency to program `inner_2.aleo` at path `/private/tmp/nix-build-leo-lang-2.4.1
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Added local dependency to program `parent.aleo` at path `/private/tmp/nix-build-leo-lang-2.4.1.
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Added local dependency to program `child.aleo` at path `/private/tmp/nix-build-leo-lang-2.4.1.d
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Added local dependency to program `child.aleo` at path `/private/tmp/nix-build-leo-lang-2.4.1.d
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Finished 'grandparent.aleo/double_wrapper_mint' (in "/private/tmp/nix-build-leo-lang-2.4.1.drv-
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Added local dependency to program `inner_1.aleo` at path `/private/tmp/nix-build-leo-lang-2.4.1
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Added local dependency to program `inner_2.aleo` at path `/private/tmp/nix-build-leo-lang-2.4.1
[1/0/2 built, 16 copied (5.9/6.0 MiB), 1.2 MiB DL] building leo-lang-2.4.1 (checkPhase):        Leo ✅ Finished 'outer.aleo/inner_1_main' (in "/private/tmp/nix-build-leo-lang-2.4.1.drv-0/outer/build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/378105

--------- Report for 'aarch64-darwin' ---------
1 package built:
leo-lang


$ /nix/store/f0zbap8bjkl9cwandhbg4hjxzrn9c048-nix-2.24.12/bin/nix-shell --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/zwolin/.cache/nixpkgs-review/pr-378105-2/nixpkgs --argstr ni
xpkgs-config-path /tmp/tmpkzqpch08.nix --argstr attrs-path /Users/zwolin/.cache/nixpkgs-review/pr-378105-2/attrs.nix --nix-path 'nixpkgs=/Users/zwolin/.cache/nixpkgs-review/pr-378105-2/nixpkgs nixpk
gs-overlays=/tmp/tmp7qxshcjs' /nix/store/gziz1qscvhsmn0k1q8hj0k00shdss7l9-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-378105-2]$ leo
CLI Arguments entry point - includes global parameters and subcommands

Usage: leo [OPTIONS] <COMMAND>

Commands:
  account  Create a new Aleo account, sign and verify messages
  new      Create a new Leo package in a new directory
  example  Create a new Leo example package in a new directory
  run      Run a program with input variables
  execute  Execute a program with input variables
  deploy   Deploy a program
  query    Query live data from the Aleo network
  build    Compile the current package as a program
  debug    Debug the current package via the interpreter
  add      Add a new on-chain or local dependency to the current package.
  remove   Remove a dependency from the current package.
  clean    Clean the output directory
  update   Update the Leo CLI
  help     Print this message or the help of the given subcommand(s)

Options:
  -d                 Print additional information for debugging
  -q                 Suppress CLI output
      --path <PATH>  Path to Leo program root folder
      --home <HOME>  Path to aleo program registry
  -h, --help         Print help
  -V, --version      Print version
```
  aarch64-linux
```
❯ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.4-asahi, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/irknf7niks2djxz4csh7sr44wwrs082y-source`
```
```
❯ nix run nixpkgs#nixpkgs-review -- pr 378105
-> Attempting to fetch eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/378105/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 16, done.
remote: Counting objects: 100% (13/13), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 16 (delta 7), reused 7 (delta 7), pack-reused 3 (from 1)
Unpacking objects: 100% (16/16), 205.80 KiB | 1.32 MiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master                 -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/378105/merge -> refs/nixpkgs-review/1
$ git worktree add /home/zwolin/.cache/nixpkgs-review/pr-378105/nixpkgs 2a5110bdf2eda15802a8b1014054a9de8d8bcb41
Preparing worktree (detached HEAD 2a5110bdf2ed)
Updating files: 100% (45956/45956), done.
HEAD is now at 2a5110bdf2ed Merge dad32c66d5c0b0cfa599149da08a87ad845d249e into cf0e7c1ab2634e89fc2c4ec479609b8250dc0ace

$ nix build --file /nix/store/3yw016ild1lr3mxdn2lf4d9wdmh41gyr-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/zwolin/.cache/nixpkgs-review/pr-378105/nixpkgs nixpkgs-overlays=/tmp/tmpecezgyil' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system aarch64-linux --argstr nixpkgs-path /home/zwolin/.cache/nixpkgs-review/pr-378105/nixpkgs --argstr nixpkgs-config-path /tmp/tmpcpj_us7w.nix --argstr attrs-path /home/zwolin/.cache/nixpkgs-review/pr-378105/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/378105

--------- Report for 'aarch64-linux' ---------
1 package built:
leo-lang


$ /nix/store/a2rp8q0jzp5cfspdcpvpsgvidp8413gr-nix-2.24.11/bin/nix-shell --argstr local-system aarch64-linux --argstr nixpkgs-path /home/zwolin/.cache/nixpkgs-review/pr-378105/nixpkgs --argstr nixpkgs-config-path /tmp/tmpcpj_us7w.nix --argstr attrs-path /home/zwolin/.cache/nixpkgs-review/pr-378105/attrs.nix --nix-path 'nixpkgs=/home/zwolin/.cache/nixpkgs-review/pr-378105/nixpkgs nixpkgs-overlays=/tmp/tmpecezgyil' /nix/store/3yw016ild1lr3mxdn2lf4d9wdmh41gyr-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-378105]$ leo --help
CLI Arguments entry point - includes global parameters and subcommands

Usage: leo [OPTIONS] <COMMAND>

Commands:
  account  Create a new Aleo account, sign and verify messages
  new      Create a new Leo package in a new directory
  example  Create a new Leo example package in a new directory
  run      Run a program with input variables
  execute  Execute a program with input variables
  deploy   Deploy a program
  query    Query live data from the Aleo network
  build    Compile the current package as a program
  debug    Debug the current package via the interpreter
  add      Add a new on-chain or local dependency to the current package.
  remove   Remove a dependency from the current package.
  clean    Clean the output directory
  update   Update the Leo CLI
  help     Print this message or the help of the given subcommand(s)

Options:
  -d                 Print additional information for debugging
  -q                 Suppress CLI output
      --path <PATH>  Path to Leo program root folder
      --home <HOME>  Path to aleo program registry
  -h, --help         Print help
  -V, --version      Print version
```
