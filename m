From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immersed-vr from unstable fails to run
Date: Sat, 19 Oct 2024 04:05:07 +0000
Message-ID: <267408.c2423555775@nixpkgs.nixlore.dev>
In-Reply-To: <267408@nixpkgs.nixlore.dev>
References: <267408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267408#issuecomment-2423555775
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## In Ubuntu 24.04.1 LTS

The result of looking for `libgpg-error` in the root directory on a newly installed Ubuntu24.04.1 LTS for testing

```txt
/usr/share/locale-langpack/en_AU/LC_MESSAGES/libgpg-error.mo
/usr/share/locale-langpack/en_GB/LC_MESSAGES/libgpg-error.mo
/usr/share/doc/libgpg-error0
/usr/share/doc/libgpg-error0/copyright
/usr/share/doc/libgpg-error0/README.gz
/usr/share/doc/libgpg-error0/changelog.Debian.gz
/usr/share/doc/libgpg-error-l10n
/usr/share/doc/libgpg-error-l10n/copyright
/usr/share/doc/libgpg-error-l10n/README.gz
/usr/share/doc/libgpg-error-l10n/changelog.Debian.gz
/usr/lib/x86_64-linux-gnu/libgpg-error.so.0
/usr/lib/x86_64-linux-gnu/libgpg-error.so.0.34.0
/var/lib/dpkg/info/libgpg-error0:amd64.md5sums
/var/lib/dpkg/info/libgpg-error0:amd64.symbols
/var/lib/dpkg/info/libgpg-error0:amd64.shlibs
/var/lib/dpkg/info/libgpg-error0:amd64.list
/var/lib/dpkg/info/libgpg-error-l10n.list
/var/lib/dpkg/info/libgpg-error0:amd64.triggers
/var/lib/dpkg/info/libgpg-error-l10n.md5sums
/snap/gnome-42-2204/176/lib/x86_64-linux-gnu/libgpg-error.so.0
/snap/gnome-42-2204/176/usr/lib/x86_64-linux-gnu/libgpg-error.so
/snap/core22/1564/usr/lib/x86_64-linux-gnu/libgpg-error.so.0
/snap/core22/1564/usr/lib/x86_64-linux-gnu/libgpg-error.so.0.32.1
/snap/core22/1564/usr/share/doc/libgpg-error0
/snap/core22/1564/usr/share/doc/libgpg-error0/changelog.Debian.gz
/snap/core22/1564/usr/share/doc/libgpg-error0/copyright
```

---

## Now immersed package in nixpkgs

I checked the FHS environment for `immersed` package, then `/usr/lib/x86_64-linux-gnu/libgpg-error.so.0` is not in the FHS environment, but in `$fhs-root/usr/lib/libgpg-error.so.0`. Perhaps if I fix this, `immersed package` might recognize `libgpg-error.so.0`.

### How to check FHS environment in `immersed package`

Run `NIXPKGS_ALLOW_UNFREE=1 nix-build` with the following file:

```nix
# shell.nix
{
  pkgs ?
    import
      (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/5c1a387a285cd1d8c5550fab20f1a7a85488dc9d.tar.gz")
      { },
}:

pkgs.immersed
```

Then check `result/bin/immersed` by: `grep fhs result/bin/immersed`. Probably the result has the FHS directory for `immersed package`.

```txt
# loop through all entries of root in the fhs environment, except its /etc.
for i in /nix/store/pkwwi968bdmm50krnzilb9s50kglwxlf-immersed-10.5.0-fhs/*; do
# loop through the entries of /etc in the fhs environment.
if [[ -d /nix/store/pkwwi968bdmm50krnzilb9s50kglwxlf-immersed-10.5.0-fhs/etc ]]; then
  for i in /nix/store/pkwwi968bdmm50krnzilb9s50kglwxlf-immersed-10.5.0-fhs/etc/*; do
```
