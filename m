From: "thegleich" <thegleich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deepin not launching programs
Date: Sat, 30 Mar 2024 15:33:11 +0000
Message-ID: <300256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300256
X-GitHub-Login: thegleich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running any app from Deepin launchpad, or from Dock does nothing. There is no error shown and nothing happens.

The only way I found to open Terminal is to create a new icon on Desktop and then opening it with a Neovim wrapper which puts me into a terminal session.

### Steps To Reproduce
```
xserver = {
  desktopManager = { deepin = { enable = true; }; };
};
```
### Expected behavior
I expect the application to start.

### Screenshots

### Additional context
Started after updating to newest nixos-unstable release, was fine with a 3 weeks old version.

Running programs from the terminal is working fine.
There might be a related warning/error in `./cache/dde-launchpad/dde-launchpad.log`:
```
2024-03-30, 16:33:31.453 [Warning] [  ] The X11 connection broke (error 1). Did the X11 server die?
```
Only service I see as failing is deepin-accounts1-daemon-service
```
ožu 30 16:09:48 earth systemd[1]: Starting Accounts1 Service...
ožu 30 16:09:48 earth systemd[1]: Started Accounts1 Service.
ožu 30 16:09:48 earth dde-system-daemon[2006]: <warning> virtual.go:49: load version file failed, err:  open /usr/share/dde-daemon/supportVirsConf.ini: no such file or directory
ožu 30 16:09:48 earth dde-system-daemon[2006]: <info> virtual.go:39: support virtual :  [hvm bochs virt vmware kvm cloud invented]
ožu 30 16:09:48 earth daemon/dde-system-daemon[2006]: virtual.go:49: load version file failed, err:  open /usr/share/dde-daemon/supportVirsConf.ini: no such file or directory
ožu 30 16:09:48 earth daemon/dde-system-daemon[2006]: virtual.go:39: support virtual :  [hvm bochs virt vmware kvm cloud invented]
ožu 30 16:09:48 earth dde-system-daemon[2006]: <warning> main.go:73: name "org.deepin.dde.Daemon1" already has the owner
ožu 30 16:09:48 earth daemon/dde-system-daemon[2006]: main.go:73: name "org.deepin.dde.Daemon1" already has the owner
ožu 30 16:09:48 earth systemd[1]: deepin-accounts1-daemon.service: Main process exited, code=exited, status=1/FAILURE
ožu 30 16:09:48 earth systemd[1]: deepin-accounts1-daemon.service: Failed with result 'exit-code'.
```
### Notify maintainers

@wineee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
➜  Desktop nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300256
