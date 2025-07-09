From: "paul-hyde" <paul-hyde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplip: /var/lib/hp/hplip.state: No such file or directory
Date: Wed, 09 Jul 2025 15:59:51 +0000
Message-ID: <423821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423821
X-GitHub-Login: paul-hyde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Printing fails due to a missing `hplip.state` file at the expected path. The `hpcups` filter attempts to access:
```
journalctl -u cups -f
Jul 09 22:36:43 alpha cupsd[31702]: [Job 23] Started filter /nix/store/rc6jzdp4wm49pxmbf764474wbjzvid6f-cups-progs/lib/cups/filter/universal (PID 31797)
Jul 09 22:36:43 alpha cupsd[31702]: [Job 23] Started filter /nix/store/rc6jzdp4wm49pxmbf764474wbjzvid6f-cups-progs/lib/cups/filter/hpcups (PID 31798)
Jul 09 22:36:43 alpha cupsd[31702]: [Job 23] Started backend /nix/store/rc6jzdp4wm49pxmbf764474wbjzvid6f-cups-progs/lib/cups/backend/hp (PID 31799)
Jul 09 22:36:43 alpha hpcups[31798]: common/utils.c 112: unable to open /nix/store/7i9pyh2zwl9yw4s9fc4kw0r8zx7b3nzb-hplip-3.25.2/var/lib/hp/hplip.state: No such file or directory
Jul 09 22:36:43 alpha hpcups[31798]: common/utils.c 162: validate_plugin_version() Failed to get Plugin version from [/nix/store/7i9pyh2zwl9yw4s9fc4kw0r8zx7b3nzb-hplip-3.25.2/var/lib/hp/hplip.state]
Jul 09 22:36:43 alpha hpcups[31798]: common/utils.c 206: Plugin version is not matching
Jul 09 22:36:43 alpha hpcups[31798]: prnt/hpcups/HPCupsFilter.cpp 510: m_Job initialization failed with error = 48
Jul 09 22:36:43 alpha hpcups[31798]: common/utils.c 277: Invalid Library hanlder pLibHandler = NULL.
Jul 09 22:36:43 alpha cupsd[31702]: [Job 23] Hint: Try setting the LogLevel to "debug" to find out more.
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 428: Found interface conf=0, iface=0, altset=0, index=1
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 390: Active kernel driver on interface=0 ret=0
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 536: claimed 7/1/2 interface
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 781: read actual device_id successfully fd=1 len=150
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 562: released 7/1/2 interface
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 961: new PRINT channel=2 clientCnt=1 channelCnt=1
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 428: Found interface conf=0, iface=0, altset=0, index=1
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 390: Active kernel driver on interface=0 ret=0
Jul 09 22:36:43 alpha hp[31799]: io/hpmud/musb.c 536: claimed 7/1/2 interface
Jul 09 22:36:44 alpha cupsd[31702]: Saving printers.conf...
Jul 09 22:36:44 alpha cupsd[31702]: Saving job.cache...
Jul 09 22:36:44 alpha cupsd[31702]: Saving subscriptions.conf...
Jul 09 22:36:44 alpha hp[31799]: prnt/backend/hp.c 376: read new pjl status: 10023
Jul 09 22:36:45 alpha cupsd[31702]: [Client 5] Started "/nix/store/rc6jzdp4wm49pxmbf764474wbjzvid6f-cups-progs/lib/cups/cgi-bin/printers.cgi" (pid=31814, file=17)
Jul 09 22:36:45 alpha hp[31799]: prnt/backend/hp.c 376: read new pjl status: 10023
Jul 09 22:36:47 alpha hp[31799]: prnt/backend/hp.c 376: read new pjl status: 10023
Jul 09 22:36:48 alpha hp[31799]: prnt/backend/hp.c 378: read pjl job_end: 0
Jul 09 22:36:48 alpha hp[31799]: prnt/backend/hp.c 376: read new pjl status: 10407
Jul 09 22:36:55 alpha cupsd[31702]: [Client 10] Started "/nix/store/rc6jzdp4wm49pxmbf764474wbjzvid6f-cups-progs/lib/cups/cgi-bin/printers.cgi" (pid=31829, file=17)
Jul 09 22:37:03 alpha hp[31799]: io/hpmud/musb.c 562: released 7/1/2 interface
Jul 09 22:37:03 alpha hp[31799]: io/hpmud/musb.c 976: removed PRINT channel=2 clientCnt=0 channelCnt=0
Jul 09 22:37:03 alpha cupsd[31702]: HP_LaserJet_Professional_M1132_MFP august 23 [09/Jul/2025:22:37:03 +0700] total 0 - localhost Test Page - -
Jul 09 22:37:03 alpha cupsd[31702]: [Job 23] Job stopped due to filter errors; please consult the syslog file for details
```
However, this path does not exist:
```
ls  /nix/store/7i9pyh2zwl9yw4s9fc4kw0r8zx7b3nzb-hplip-3.25.2/var/lib/hp/hplip.state
ls: cannot access '/nix/store/7i9pyh2zwl9yw4s9fc4kw0r8zx7b3nzb-hplip-3.25.2/var/lib/hp/hplip.state': No such file or directory
```
The actual file is located at:
```
ls  /nix/store/*-hplip-3.25.2/var/lib/hp/hplip.state
/nix/store/vg5d9wjnkjlknwd1311wbl3cxzfwif0l-hplip-3.25.2/var/lib/hp/hplip.state
```

### Steps to reproduce

```nix
{
    services.printing = {
      enable = true;
      drivers = [ pkgs.hplip pkgs.hplipWithPlugin ];
    };
    hardware.sane.enable = true;
    hardware.sane.extraBackends = [ pkgs.hplipWithPlugin ];
}
```
I tried to print a test page using the `cups` web ui and the `lp` command.

### Expected behaviour

It should print test page.

### Additional context

- I have printer model `HP_LaserJet_Professional_M1132_MFP`.
- I tried to reboot, rebuild+switch, collect garbage.

### Log file
[log.log](https://github.com/user-attachments/files/21146797/log.log)

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250627.30e2e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source`

@ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423821
