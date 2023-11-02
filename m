From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.kubo: state-related "cannot connect to the api" error
Date: Thu, 02 Nov 2023 16:24:31 +0000
Message-ID: <265048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265048
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After some sequence of actions that I couldn't yet identify (presumably, some of the `ipfs add --pin` commands) the ipfs service becomes unresponsive like so:
```bash
❯ id
...
groups=...,261(ipfs)
❯ ipfs config show
Error: cannot connect to the api. Is the daemon running? To run as a standalone CLI command remove the api file in `$IPFS_PATH/api`
❯ ipfs add --pin thing.pth 
Error: cannot connect to the api. Is the daemon running? To run as a standalone CLI command remove the api file in `$IPFS_PATH/api`
❯ ipfs get QmR8k6jDhmFdaveqp3C7u2UaomJcQvmYbG7V5vDUne1mPL
Error: cannot connect to the api. Is the daemon running? To run as a standalone CLI command remove the api file in `$IPFS_PATH/api`
❯ systemctl status ipfs.service
● ipfs.service - InterPlanetary File System (IPFS) daemon
     Loaded: loaded (/etc/systemd/system/ipfs.service; enabled; preset: enabled)
    Drop-In: /nix/store/v98qzx1zzingvvmi51h3mpp7x8q711mf-system-units/ipfs.service.d
             └─overrides.conf
     Active: active (running) since Tue 2023-10-31 19:28:36 UTC; 1 day 20h ago
     ...
❯ cat $IPFS_PATH/api
/unix/run/ipfs.sock
❯ stat /run/ipfs.sock 
  File: /run/ipfs.sock
  Size: 0               Blocks: 0          IO Block: 4096   socket
Device: 0,22    Inode: 2054        Links: 1
Access: (0660/srw-rw----)  Uid: (  261/    ipfs)   Gid: (  261/    ipfs)
...
```
### Steps To Reproduce

The actual configuration I'm running is:
```nix
  services.kubo.enable = true;
  services.kubo.enableGC = true;
  services.kubo.autoMount = true;
  services.kubo.settings.Addresses.API = [ "/ip4/127.0.0.1/tcp/2324" ];
  services.kubo.settings.Addresses.Gateway = [ "/ip4/yyyyyy/tcp/8080" ];
  services.kubo.settings.Gateway.NoFetch = true;
  services.kubo.settings.Gateway.PublicGateways."ipfs.xxxxxx.net" = {
    Paths = [ "/ipfs" ];
  };
  services.kubo.settings.Gateway.PublicGateways."ipfs.zzzzz.net" = {
    Paths = [ "/ipfs" ];
  };

  services.kubo.settings.Mounts.FuseAllowOther = true;

  systemd.services.chmod-kubo = {
    enable = true;
    script = ''
      chmod -R g+rx "${config.services.kubo.dataDir}"
    '';
    after = [ "ipfs.service" ];
    requiredBy = [ "ipfs.service" ];
  };

```
However, switching to the minimal configuration below does not fix the issue if I retain the mutable data:
```nix
    services.kubo.enable = true;
```
It also takes a reboot before `ipfs.service` can successfully start after switching between these configurations. The error is:
```
ipfs[2230092]: panic: runtime error: index out of range [0] with length 0
ipfs[2230092]: goroutine 1 [running]:
ipfs[2230092]: main.serveHTTPApi(0xc000234bd0, 0xc0000d43c0)
ipfs[2230092]:         github.com/ipfs/kubo/cmd/ipfs/daemon.go:726 +0x1173
ipfs[2230092]: main.daemonFunc(0xc000234bd0, {0x235cce0?, 0x2c7c278?}, {0x256e0c0?, 0xc0000d43c0})
ipfs[2230092]:         github.com/ipfs/kubo/cmd/ipfs/daemon.go:507 +0x1b31
ipfs[2230092]: github.com/ipfs/go-ipfs-cmds.(*executor).Execute(0xc00026c0c0?, 0xc000234bd0, {0x7f62dc107848, 0xc0002a50e0}, {0x256e0c0, 0xc0000d43c0})
ipfs[2230092]:         github.com/ipfs/go-ipfs-cmds@v0.10.0/executor.go:88 +0x135
ipfs[2230092]: main.tracingWrappedExecutor.Execute({{0x2c88ca0?, 0xc0007d8098?}}, 0xc000234bd0, {0x7f62dc107848, 0xc0002a50e0}, {0x256e0c0, 0xc0000d43c0})
ipfs[2230092]:         github.com/ipfs/kubo/cmd/ipfs/main.go:352 +0x3cb
ipfs[2230092]: github.com/ipfs/go-ipfs-cmds/cli.Run({0x2c9e8f0?, 0xc000374e10?}, 0x3e3a8c0, {0xc000052040, 0x2, 0x2}, 0x2827fb0a44cba?, 0x0?, 0xc0000a4038, 0x2a51e60, ...)
ipfs[2230092]:         github.com/ipfs/go-ipfs-cmds@v0.10.0/cli/run.go:137 +0x8e3
ipfs[2230092]: main.mainRet()
ipfs[2230092]:         github.com/ipfs/kubo/cmd/ipfs/main.go:199 +0x4f6
ipfs[2230092]: main.main()
ipfs[2230092]:         github.com/ipfs/kubo/cmd/ipfs/main.go:84 +0x13
systemd[1]: ipfs.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: ipfs.service: Failed with result 'exit-code'.
systemd[1]: Failed to start InterPlanetary File System (IPFS) daemon.
systemd[1]: ipfs.service: Consumed 437ms CPU time, received 87.3K IP traffic, sent 69.8K IP traffic.
systemd[1]: ipfs.service: Scheduled restart job, restart counter is at 5.
systemd[1]: ipfs.service: Start request repeated too quickly.
systemd[1]: ipfs.service: Failed with result 'exit-code'.
systemd[1]: Failed to start InterPlanetary File System (IPFS) daemon.
systemd[1]: ipfs.service: Consumed 437ms CPU time, received 87.3K IP traffic, sent 69.8K IP traffic.

```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Luflosi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231029.90e85bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(ss): `"nixgl"`
 - channels(root): `"nixgl, nixos-21.05.2132.733682c3292"`
 - nixpkgs: `/nix/store/kii30vrsz832yg94v9w2imlwn8pp69xq-source`
[user@system:~]$ nix flake metadata nixpkgs
Resolved URL:  path:/nix/store/kii30vrsz832yg94v9w2imlwn8pp69xq-source?lastModified=1698553279&narHash=sha256-T/9P8yBSLcqo/v%2BFTOBK%2B0rjzjPMctVymZydbvR/Fak%3D&rev=90e85bc7c1a6fc0760a94ace129d3a1c61c3d035
Locked URL:    path:/nix/store/kii30vrsz832yg94v9w2imlwn8pp69xq-source?lastModified=1698553279&narHash=sha256-T/9P8yBSLcqo/v%2BFTOBK%2B0rjzjPMctVymZydbvR/Fak%3D&rev=90e85bc7c1a6fc0760a94ace129d3a1c61c3d035
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/kii30vrsz832yg94v9w2imlwn8pp69xq-source
Revision:      90e85bc7c1a6fc0760a94ace129d3a1c61c3d035
Last modified: 2023-10-29 04:21:19
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265048
