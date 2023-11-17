From: "cody4k" <cody4k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DRBD sbin/drbdadm: No such file or directory
Date: Fri, 17 Nov 2023 20:32:53 +0000
Message-ID: <268172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268172
X-GitHub-Login: cody4k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package "drbd" installs the drbdadm binary to /nix/store/g3hcxqip21yhg6gmqjcy064pi7jj8k74-drbd-9.19.1/bin/drbdadm
The systemd unit has ExecStart=/nix/store/g3hcxqip21yhg6gmqjcy064pi7jj8k74-drbd-9.19.1/sbin/drbdadm up all

Because the drbdadm binary is under /bin and the systemd unit points to it under /sbin, starting the unit results in:
drbd.service: Failed at step EXEC spawning /nix/store/g3hcxqip21yhg6gmqjcy064pi7jj8k74-drbd-9.19.1/sbin/drbdadm: No such file or directory

### Steps To Reproduce
Steps to reproduce the behavior:
1. add   "services.drbd.enable = true;" to configuration.nix
2. nixos-rebuild switch
3.  service fails to start with the following error:
Nov 17 12:09:53 CEC-NIXStation (drbdadm)[32323]: drbd.service: Failed at step EXEC spawning **/nix/store/3k7zqhjgh53y6pd5ibrkhr333cz7x1rx-drbd-9.19.1/sbin/drbdadm: No such file or directory


running "which drbdadm"
results: "/run/current-system/sw/bin/drbdadm"

running "ls -l /run/current-system/sw/bin/drbdadm"
results:                   "/nix/store/g3hcxqip21yhg6gmqjcy064pi7jj8k74-drbd-9.19.1/bin/drbdadm"

running: "grep drbdadm /etc/systemd/system/drbd.service"
results: "ExecStart=/nix/store/g3hcxqip21yhg6gmqjcy064pi7jj8k74-drbd-9.19.1/sbin/drbdadm up all
              ExecStop=/nix/store/g3hcxqip21yhg6gmqjcy064pi7jj8k74-drbd-9.19.1/sbin/drbdadm down all"

### Expected behavior
Service unit has correct path to binary and starts successfully.

### Additional context
My guess is one of these needs to be updated, so both point to same location:

nixos/modules/services/network-filesystems/drbd.nix:
	58	ExecStart = "${pkgs.drbd}/sbin/drbdadm up all";
        59	ExecStop = "${pkgs.drbd}/sbin/drbdadm down all";


pkgs/os-specific/linux/drbd/default.nix:
	46	    "--sbindir=${placeholder "out"}/bin"

### Notify maintainers

@ryantm
@astro


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05.3427.e5f018cf150e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268172
