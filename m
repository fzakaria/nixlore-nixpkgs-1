From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: bring back enablePrivSep option, nixos/release-notes: remove duplicate note
Date: Thu, 10 Oct 2024 16:19:33 +0000
Message-ID: <347578.c2405545529@nixpkgs.nixlore.dev>
In-Reply-To: <347578@nixpkgs.nixlore.dev>
References: <347578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347578#issuecomment-2405545529
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Capabilites with use enablePrivSep:
```
CapInh: 0000000000000000
CapPrm: 0000000000000000
CapEff: 0000000000000000
CapBnd: 00000000000434c0
CapAmb: 0000000000000000
```
```
0x00000000000434c0=cap_setgid,cap_setuid,cap_net_bind_service,cap_net_admin,cap_net_raw,cap_sys_chroot
```

Capabilites without use enablePrivSep and run as unprivileged user:
```
CapInh: 0000000000203500
CapPrm: 0000000000003400
CapEff: 0000000000003400
CapBnd: 000001f3f5fcffff
CapAmb: 0000000000003400
```
```
0x0000000000203500=cap_setpcap,cap_net_bind_service,cap_net_admin,cap_net_raw,cap_sys_admin
0x0000000000003400=cap_net_bind_service,cap_net_admin,cap_net_raw
0x000001f3f5fcffff=cap_chown,cap_dac_override,cap_dac_read_search,cap_fowner,cap_fsetid,cap_kill,cap_setgid,cap_setuid,cap_setpcap,cap_linux_immutable,cap_net_bind_service,cap_net_broadcast,cap_net_admin,cap_net_raw,cap_ipc_lock,cap_ipc_owner,cap_sys_chroot,cap_sys_ptrace,cap_sys_pacct,cap_sys_admin,cap_sys_boot,cap_sys_nice,cap_sys_resource,cap_sys_tty_config,cap_lease,cap_audit_write,cap_audit_control,cap_setfcap,cap_mac_override,cap_mac_admin,cap_block_suspend,cap_audit_read,cap_perfmon,cap_bpf,cap_checkpoint_restore
```

Capabilites with use enablePrivSep and run as unprivileged user:
```
CapInh: 0000000000043440
CapPrm: 0000000000043440
CapEff: 0000000000043440
CapBnd: 000001ffffffffff
CapAmb: 0000000000043440

0x0000000000043440=cap_setgid,cap_net_bind_service,cap_net_admin,cap_net_raw,cap_sys_chroot
```

Edit: Updated the test results.
