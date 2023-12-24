From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=9Cnix-env_--upgrade=E2=80=9D_says_=E2=80=9CUnsupport?= =?utf-8?q?ed_Nix_system:_aarch64-darwin=E2=80=9D?=
Date: Sun, 24 Dec 2023 17:12:33 +0000
Message-ID: <274817.c1868560604@nixpkgs.nixlore.dev>
In-Reply-To: <274817@nixpkgs.nixlore.dev>
References: <274817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274817#issuecomment-1868560604
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's consistent with what's happening on my side. I've made kind-of workaround (? sorry it's really hacky; I still consider myself nix noob).

sys info:
```shell
root# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/var/root/.nix-defexpr/channels/nixpkgs`
```
```shell
root# nix-shell -q
```
result
```shell
bandwhich-0.21.1
bash-interactive-5.2-p21
bat-0.24.0
btop-1.2.13
cachix-1.6.1
chafa-1.12.5
charm-0.12.6
colima-0.6.7
delta-0.16.5
docker-24.0.5
du-dust-0.8.6
dua-2.23.0
duf-0.8.1
eza-0.17.0
fclones-0.34.0
fd-9.0.0
fend-1.3.3
ffsend-0.2.76
flyctl-0.1.134
fzf-0.44.1
git-lfs-3.4.1
git-minimal-2.42.0
gitoxide-0.31.1
gitui-0.24.3
glow-1.5.1
gnumake-4.4.1
gnupg-2.4.1
go-1.21.5
gptman-1.0.2
inetutils-2.4
inlyne-0.3.2
ipatool-2.1.3
jiq-0.7.2
jq-1.7
jwt-hack-1.1.2
kitty-0.31.0
lemmeknow-0.8.0
lldb-17.0.6
melt-0.6.0
micromamba-1.5.4
nextdns-1.41.0
ngrep-1.47
nix-2.19.2
nix-melt-0.1.2
nix-tree-0.3.1
nmap-7.94
nomino-1.3.3
nss-cacert-3.95
oq-1.3.4
pastel-0.9.0
procs-0.14.4
protonmail-bridge-3.7.1
pspg-5.8.1
pv-1.8.5
rectangle-0.75
rustup-1.26.0
shellharden-4.3.0
shfmt-3.7.0
sipcalc-1.1.6
slides-0.9.0
tldr-1.6.0
tv-0.7.0
viu-1.4.0
vivid-0.9.0
xh-0.20.1
xxh-0.8.12
xxHash-0.8.2
zoxide-unstable-2023-11-20
zstd-1.5.5
```
everything seems to work if using `nix-env --upgrade --attr nixpkgs.<versionless package name> --attr ...`

so I've hacked some shell magic which prepares the input for `nix-env --upgrade`, stripping off the version info (yes it's stupid but I dunno of the better way:) ).

Also it's hardcoded to patch things like:

- _bash-interactive_ -> _**bashInteractive**_
- _git-minimal_ -> **_gitMinimal_**
- ...
```shell
nix-shell -p ripgrep --run sh < <(cat <<'EOF'
nix-env -q | rg -o '^([a-zA-Z-]+)[.-](?:[\d.-]+)*' --replace '--attr nixpkgs.$1' | sed -e 's/-i/I/g;s/-min/Min/g;s/nss-//g;s/-unstable//g'
EOF
)
```
result
```shell
--attr nixpkgs.bandwhich
--attr nixpkgs.bashInteractive
--attr nixpkgs.bat
--attr nixpkgs.btop
--attr nixpkgs.cachix
--attr nixpkgs.chafa
--attr nixpkgs.charm
--attr nixpkgs.colima
--attr nixpkgs.delta
--attr nixpkgs.docker
--attr nixpkgs.du-dust
--attr nixpkgs.dua
--attr nixpkgs.duf
--attr nixpkgs.eza
--attr nixpkgs.fclones
--attr nixpkgs.fd
--attr nixpkgs.fend
--attr nixpkgs.ffsend
--attr nixpkgs.flyctl
--attr nixpkgs.fzf
--attr nixpkgs.git-lfs
--attr nixpkgs.gitMinimal
--attr nixpkgs.gitoxide
--attr nixpkgs.gitui
--attr nixpkgs.glow
--attr nixpkgs.gnumake
--attr nixpkgs.gnupg
--attr nixpkgs.go
--attr nixpkgs.gptman
--attr nixpkgs.inetutils
--attr nixpkgs.inlyne
--attr nixpkgs.ipatool
--attr nixpkgs.jiq
--attr nixpkgs.jq
--attr nixpkgs.jwt-hack
--attr nixpkgs.kitty
--attr nixpkgs.lemmeknow
--attr nixpkgs.lldb
--attr nixpkgs.melt
--attr nixpkgs.micromamba
--attr nixpkgs.nextdns
--attr nixpkgs.ngrep
--attr nixpkgs.nix
--attr nixpkgs.nix-melt
--attr nixpkgs.nix-tree
--attr nixpkgs.nmap
--attr nixpkgs.nomino
--attr nixpkgs.cacert
--attr nixpkgs.oq
--attr nixpkgs.pastel
--attr nixpkgs.procs
--attr nixpkgs.protonmail-bridge
--attr nixpkgs.pspg
--attr nixpkgs.pv
--attr nixpkgs.rectangle
--attr nixpkgs.rustup
--attr nixpkgs.shellharden
--attr nixpkgs.shfmt
--attr nixpkgs.sipcalc
--attr nixpkgs.slides
--attr nixpkgs.tldr
--attr nixpkgs.tv
--attr nixpkgs.viu
--attr nixpkgs.vivid
--attr nixpkgs.xh
--attr nixpkgs.xxh
--attr nixpkgs.xxHash
--attr nixpkgs.zoxide
--attr nixpkgs.zstd
```
and now - the actual upgrade command:
```shell
nix-shell -p ripgrep gnused --run sh < <(cat <<'EOF'
nix-env -q | rg -o '^([a-zA-Z-]+)[.-](?:[\d.-]+)*' --replace '--attr nixpkgs.$1' | sed -e 's/-i/I/g;s/-min/Min/g;s/nss-//g;s/-unstable//g' | xargs nix-env --upgrade
EOF
)
```
it works fine (note `gnused`, it's needed because macOS `sed` doesn't support chaining, apparently)

-------------------

But: i found something strange, e.g. for `zstd` package:
```shell
nix-env --upgrade --attr nixpkgs.zstd
```
works as expected, but
```shell
nix-env --upgrade zstd
```
does something different:
```shell
upgrading 'zstd-1.5.5' to 'zstd-20230618-git'
this derivation will be built:
  /nix/store/dhzys44yfkcb19m3h96jgn4x7i791vmd-zstd-20230618-git.drv
...
BUILD FAILED: Unable to load foreign library (LIBZSTD).
  Error opening shared object "libzstd.dylib":
  dlopen(libzstd.dylib, 0x000A): tried: 'libzstd.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibzstd.dylib' (no such file), '/usr/lib/libzstd.dylib' (no such file, not in dyld cache), 'libzstd.dylib' (no such file).
error: builder for '/nix/store/dhzys44yfkcb19m3h96jgn4x7i791vmd-zstd-20230618-git.drv' failed with exit code 1
```
which results in build failure (but that's another story).

I guess this invocation is close to what `nix-env --upgrade` or `nix-env --upgrade '.*'` does?

Again, I might be misunderstanding things because of noobness, on the other hand it's not really obvious contract.
