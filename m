From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Tue, 07 May 2024 05:05:57 +0000
Message-ID: <289593.c2097453918@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-2097453918
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig thanks!
- [X] `nix -L build -f . nixosTests.systemd-confinement` passed for me
- [X] My confinement of `services.miniflux` using `DynamicUser=true` worked.
- [X] `systemd.services.public-inbox-init.confinement = true` fails at runtime with the usual cryptic error messages due to [`RootDirectory = "/var/empty"; TemporaryFileSystem = "/";`](https://github.com/NixOS/nixpkgs/blob/9fb582619d1397a8cb64cfe28896a064fa1b33cb/nixos/modules/services/mail/public-inbox.nix#L111):
```
Failed to create /var/empty/usr: Operation not permitted
Failed to create destination mount point node '/var/empty/bin/sh': No such file or directory
Failed to mount /nix/store/gdc7yg4hral8i89p9w4gi6496w1p505z-dash-0.5.12/bin/dash to /var/empty/bin/sh: No such file or directory
public-inbox-init.service: Failed to set up mount namespacing: /var/empty/bin/sh: No such file or directory
public-inbox-init.service: Failed at step NAMESPACE spawning /nix/store/ddhngjm9bahdzgimx6bppkzzgd3hjbas-unit-script-public-inbox-init-start/bin/public-inbox-init-star>
```

Maybe we should:
1. Remove `lib.mkDefault` from `systemd-confinement`'s `RootDirectory=` to get a build-time error, or maybe use `lib.mkForce`?
2. Add an assertion in `systemd-confinement` checking that there is no `"/"` in `TemporaryFileSystem`'s list.
3. Make `services.public-inbox` only set `RootDirectory=` and `TemporaryFileSystem=/` when `confinement` is not enabled. I'll prepare a PR for that, though I'll much prefer to just have `confinement` enabled by default on that service…
