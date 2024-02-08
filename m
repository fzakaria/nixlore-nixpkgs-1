From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `man install` reports corrupt index cache
Date: Thu, 08 Feb 2024 22:29:58 +0000
Message-ID: <287316.c1935035801@nixpkgs.nixlore.dev>
In-Reply-To: <287316@nixpkgs.nixlore.dev>
References: <287316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287316#issuecomment-1935035801
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried myself on `nixos-23.11`:
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.15, NixOS, 23.11 (Tapir), 23.11.25e3d4c.flake-dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/etc/channels/nixpkgs`
 ```
Combination of:
```nix
documentation.man.generateCaches = true;
environment.systemPackages = [ pkgs.nodePackages.npm ];
```
leads to this:
```
man install
/etc/profiles/per-user/ghpzin/bin/man: bad fetch on multi key install	1
/etc/profiles/per-user/ghpzin/bin/man: index cache /nix/store/fxqym6dkm7szxr63nbcwvpsz82jygam8-man-cache/index.bt corrupt
```
Both:
`man 1 install` - "install - copy files and set attributes"
and
`man 5 install` - "install - Download and install node and npm"
work.
I can only assume this is the problem:
`found 2 names/extensions`
with `npm` somehow conflicting with default man entry for `install`.
