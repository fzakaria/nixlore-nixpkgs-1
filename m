From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: issues with llvmPackages_17.stdenv on macOS ( reproducible with micromamba, codesigning involved)
Date: Sat, 03 Feb 2024 04:07:00 +0000
Message-ID: <285947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285947
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`llvmPackages_17.stdenv` fails in a weird way, which I only could reproduce with `micromamba`, currently; code sign being broken is one of the symptoms.

### Steps To Reproduce

#### 1. Install `micromamba` with overriden stdenv, e.g. using the script below:
```nix
#!/bin/sh
set -e

d="$(mktemp -d)"
pushd "$d"

cat <<'EOF' > flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/5ad9903c16126a7d949101687af0aa589b1d7d3d";
    systems.url = "github:nix-systems/default-darwin";
    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.systems.follows = "systems";
    };
  };

  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        inherit (pkgs.llvmPackages_17) stdenv;
      in
      with pkgs; {
        packages.default = micromamba.override {
          stdenv = stdenv;
        };
      });
}
EOF

git init
git add flake.nix

nix --option experimental-features 'nix-command flakes' profile install

popd || true

micromamba init -s "$(basename "$SHELL")" --prefix ~/.micromamba # or one of your choice
```
#### 2. restart your shell
#### 3. activate default env and launch python installation; observe it's broken
```shell
$ micromamba activate
(base) $ micromamba install python

conda-forge/osx-arm64                                8.4MB @   3.5MB/s  2.4s
conda-forge/noarch                                  13.4MB @   4.4MB/s  3.1s
warning  libmamba Could not find macOS version by calling 'sw_vers -productVersion'
    Please file a bug report.
    **Error**: Broken pipe
...
**critical** libmamba Could not codesign executable: Broken pipe</b>
```
Click to expand full log
```shell
(base) airstation:tmp.iqXxhUBEWW ic$ micromamba install python
conda-forge/osx-arm64                                8.4MB @   3.5MB/s  2.4s
conda-forge/noarch                                  13.4MB @   4.4MB/s  3.1s
warning  libmamba Could not find macOS version by calling 'sw_vers -productVersion'
    Please file a bug report.
    Error: Broken pipe
warning  libmamba osx version not found (virtual package skipped)

Transaction

  Prefix: /Users/ic/dev/.dotfiles/.micromamba

  Updating specs:

   - python


  Package             Version  Build               Channel          Size
──────────────────────────────────────────────────────────────────────────
  Install:
──────────────────────────────────────────────────────────────────────────

  + xz                  5.2.6  h57fd34a_0          conda-forge     236kB
  + libexpat            2.5.0  hb7217d7_1          conda-forge      63kB
  + ncurses               6.4  h7ea286d_0          conda-forge     799kB
  + bzip2               1.0.8  h93a5062_5          conda-forge     122kB
  + libffi              3.4.2  h3422bc3_5          conda-forge      39kB
  + libzlib            1.2.13  h53f4e23_5          conda-forge      48kB
  + ca-certificates  2024.2.2  hf0a4a13_0          conda-forge     156kB
  + readline              8.2  h92ec313_1          conda-forge     250kB
  + tk                 8.6.13  h5083fa2_1          conda-forge       3MB
  + libsqlite          3.44.2  h091b4b1_0          conda-forge     815kB
  + openssl             3.2.1  h0d3ecfb_0          conda-forge       3MB
  + tzdata              2024a  h0c530f3_0          conda-forge     120kB
  + python             3.12.1  hdf0ec26_1_cpython  conda-forge      13MB
  + wheel              0.42.0  pyhd8ed1ab_0        conda-forge      58kB
  + setuptools         69.0.3  pyhd8ed1ab_0        conda-forge     471kB
  + pip                23.3.2  pyhd8ed1ab_0        conda-forge       1MB

  Summary:

  Install: 16 packages

  Total download: 24MB

──────────────────────────────────────────────────────────────────────────



Transaction starting
libexpat                                            63.4kB @ 317.9kB/s  0.2s
libffi                                              39.0kB @ 144.7kB/s  0.3s
bzip2                                              122.3kB @ 444.9kB/s  0.3s
xz                                                 235.7kB @ 762.8kB/s  0.3s
wheel                                               57.6kB @ 155.9kB/s  0.1s
libzlib                                             48.1kB @ 123.6kB/s  0.1s
ncurses                                            799.2kB @   1.7MB/s  0.5s
ca-certificates                                    155.7kB @ 288.0kB/s  0.2s
tzdata                                             119.8kB @ 191.5kB/s  0.1s
readline                                           250.4kB @ 356.5kB/s  0.2s
libsqlite                                          815.3kB @ 640.7kB/s  0.6s
pip                                                  1.4MB @   1.1MB/s  0.7s
openssl                                              2.9MB @   1.9MB/s  1.3s
setuptools                                         470.5kB @ 307.0kB/s  0.3s
tk                                                   3.1MB @   1.9MB/s  1.4s
python                                              13.1MB @   3.6MB/s  3.3s
Linking xz-5.2.6-h57fd34a_0
Linking libexpat-2.5.0-hb7217d7_1
Linking ncurses-6.4-h7ea286d_0
critical libmamba Could not codesign executable: Broken pipe
```
### Environment
```shell
$ sw_vers ; echo ; name -v

ProductName:		macOS
ProductVersion:		14.3
BuildVersion:		23D56

Darwin Kernel Version 23.3.0: Wed Dec 20 21:30:27 PST 2023; root:xnu-10002.81.5~7/RELEASE_ARM64_T8103
```
### Flake metadata
```shell
$ nix flake metadata --json | jq '.locks.nodes'
```
Click to expand
```json
{
  "flake-utils": {
    "inputs": {
      "systems": [
        "systems"
      ]
    },
    "locked": {
      "lastModified": 1705309234,
      "narHash": "sha256-uNRRNRKmJyCRC/8y1RqBkqWBLM034y4qN7EprSdmgyA=",
      "owner": "numtide",
      "repo": "flake-utils",
      "rev": "1ef2e671c3b0c19053962c07dbda38332dcebf26",
      "type": "github"
    },
    "original": {
      "owner": "numtide",
      "repo": "flake-utils",
      "type": "github"
    }
  },
  "nixpkgs": {
    "locked": {
      "lastModified": 1706683685,
      "narHash": "sha256-FtPPshEpxH/ewBOsdKBNhlsL2MLEFv1hEnQ19f/bFsQ=",
      "owner": "NixOS",
      "repo": "nixpkgs",
      "rev": "5ad9903c16126a7d949101687af0aa589b1d7d3d",
      "type": "github"
    },
    "original": {
      "owner": "NixOS",
      "repo": "nixpkgs",
      "rev": "5ad9903c16126a7d949101687af0aa589b1d7d3d",
      "type": "github"
    }
  },
  "root": {
    "inputs": {
      "flake-utils": "flake-utils",
      "nixpkgs": "nixpkgs",
      "systems": "systems"
    }
  },
  "systems": {
    "locked": {
      "lastModified": 1689347925,
      "narHash": "sha256-ozenz5bFe1UUqOn7f60HRmgc01BgTGIKZ4Xl+HbocGQ=",
      "owner": "nix-systems",
      "repo": "default-darwin",
      "rev": "2235d7e6cc29ae99878133c95e9fe5e157661ffb",
      "type": "github"
    },
    "original": {
      "owner": "nix-systems",
      "repo": "default-darwin",
      "type": "github"
    }
  }
}
```
### Nix Config
```shell
$ nix show-config
```
Click to expand
```ini
accept-flake-config = true
access-tokens = 
allow-dirty = true
allow-import-from-derivation = true
allow-symlinked-store = false
allow-unsafe-native-code-during-evaluation = false
allowed-impure-host-deps = /System/Library /bin/sh /dev /usr/lib
allowed-uris = 
allowed-users = *
always-allow-substitutes = false
auto-allocate-uids = false
auto-optimise-store = true
bash-prompt = 
bash-prompt-prefix = 
bash-prompt-suffix = 
build-hook = /nix/store/narhcfp7qsrlf5g6zshkfkm8c5q8lxdw-nix-2.19.3/bin/nix __build-remote
build-poll-interval = 5
build-users-group = nixbld
builders = @/etc/nix/machines
builders-use-substitutes = false
commit-lockfile-summary = 
compress-build-log = true
connect-timeout = 0
cores = 8
darwin-log-sandbox-violations = false
diff-hook = 
download-attempts = 5
download-speed = 0
eval-cache = true
experimental-features = fetch-tree flakes nix-command
extra-platforms = x86_64-darwin
fallback = false
flake-registry = https://channels.nixos.org/flake-registry.json
fsync-metadata = false
gc-reserved-space = 8388608
hashed-mirrors = 
http-connections = 25
http2 = true
id-count = 128
ignore-try = false
impersonate-linux-26 = false
impure-env = 
keep-build-log = true
keep-derivations = true
keep-env-derivations = false
keep-failed = false
keep-going = false
keep-outputs = false
log-lines = 10
max-build-log-size = 0
max-free = 18446744073709551615
max-jobs = 8
max-silent-time = 0
max-substitution-jobs = 16
min-free = 0
min-free-check-interval = 5
nar-buffer-size = 33554432
narinfo-cache-negative-ttl = 3600
narinfo-cache-positive-ttl = 2592000
netrc-file = /etc/nix/netrc
nix-path = /Users/ic/.nix-defexpr/channels nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixpkgs /nix/var/nix/profiles/per-user/root/channels
plugin-files = 
post-build-hook = 
pre-build-hook = 
preallocate-contents = false
print-missing = true
pure-eval = true
require-drop-supplementary-groups = false
require-sigs = true
restrict-eval = false
run-diff-hook = false
sandbox = false
sandbox-fallback = true
sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /bin/bash /bin/sh /private/tmp /private/var/tmp /usr/lib
secret-key-files = 
show-trace = false
ssl-cert-file = /nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt
stalled-download-timeout = 300
start-id = 56930
store = auto
substitute = true
substituters = https://cache.nixos.org/
sync-before-registering = false
system = aarch64-darwin
system-features = apple-virt benchmark big-parallel nixos-test
tarball-ttl = 3600
timeout = 0
trace-function-calls = false
trace-verbose = false
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
trusted-substituters = 
trusted-users = root ic
upgrade-nix-store-path-url = https://github.com/NixOS/nixpkgs/raw/master/nixos/modules/installer/tools/nix-fallback-paths.nix
use-case-hack = true
use-registries = true
use-sqlite-wal = true
use-xdg-base-directories = false
user-agent-suffix = 
warn-dirty = true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285947
