From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Sun, 23 Jun 2024 19:00:14 +0000
Message-ID: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I was happy to learn that in NixOS 24.05 the virtualization module gained [NSS module support for libvirtd](https://github.com/NixOS/nixpkgs/commit/412543ddd83f4ee235ee32772afc19483aaf83ab).

However, I found it not working: `getent hosts <hostname>` does not resolve to an IP address, even though the VM host name and IP is present in libvirt.

### Steps To Reproduce

With the following NixOS configuration:
```nix
virtualisation = {
    libvirtd = {
      enable = true;
      nss = {
        enable = true;
        enableGuest = true;
      };
    };
  };
```
The following entry in `/etc/nsswitch.conf` is correctly created:
```
hosts:     mymachines resolve [!UNAVAIL=return] files myhostname libvirt libvirt_guest dns
```
The path to `libnss_libvirt.so.2` and `libnss_libvirt_guest.so.2` is also correctly added to the `LD_LIBRARY_PATH` environment variable of the `nscd.service`, as evidenced by `systemctl show nscd`:
```
Environment=LD_LIBRARY_PATH=/nix/store/gzvzqc3lyya4xwjrplmfk3x6l160rr62-libvirt-10.0.0/lib:/nix/store/xjiifrz7ha6s29gp0p0j3w0155phxmia-systemd-255.6/lib
```
The data source of `libnss_libvirt*` [are plain text files](https://github.com/libvirt/libvirt/blob/v10.4.0/tools/nss/libvirt_nss.c#L134) in `/var/lib/libvirt/dnsmasq`, which makes it a lot easier to reproduce the issue because no actual VMs have to be created using libvirt. Here are two files that can be used for reproduction (**Note:** The `expiry-time` below is significant, and should lie in your future, otherwise the name lookups will not work.)

`/var/lib/libvirt/dnsmasq/virbr0.macs`:
```
[
  {
    "domain": "debian11",
    "macs": [
      "52:54:00:60:dc:fe"
    ]
  }
] 
```
`/var/lib/libvirt/dnsmasq/virbr0.status`:
```
[
  {
    "ip-address": "192.168.122.8",
    "mac-address": "52:54:00:60:dc:fe",
    "hostname": "debian11",
    "expiry-time": 1819155914
  }
] 
```
The actual querying of the name can now be done with `getent hosts debian11`. **This does not return a result (exit code 2).**

### Expected behavior

`getent hosts debian11` should return the IP address `192.168.122.8`.

### Additional context

Having more than one directory in `LD_LIBRARY_PATH` does not work.

Having just one directory in `LD_LIBRARY_PATH`, the libvirt one, does work.

To verify those two statements, do the following steps as `root`.

Please take extra care below to distinguish between `nscd` and `nsncd`.
```sh
systemctl stop nscd
nix-shell -p nsncd
LD_LIBRARY_PATH="/nix/store/gzvzqc3lyya4xwjrplmfk3x6l160rr62-libvirt-10.0.0/lib" NSNCD_WORKER_COUNT=1 NSNCD_HANDOFF_TIMOUT=10 strace -f nsncd 2>&1 | grep dnsmasq # adapt the libvirt path to your Nix store
```
In a different terminal, the name resolution is successful:
```
getent hosts debian11
# ->192.168.122.8   debian11
```
`strace` in the first terminal shows that the data source `/var/lib/libvirt/ndsmasq` is actually consulted:
```
[pid  9358] openat(AT_FDCWD, "/var/lib/libvirt/dnsmasq/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
[pid  9358] openat(AT_FDCWD, "/var/lib/libvirt/dnsmasq//virbr0.status", O_RDONLY) = 8
[pid  9358] openat(AT_FDCWD, "/var/lib/libvirt/dnsmasq/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
[pid  9358] openat(AT_FDCWD, "/var/lib/libvirt/dnsmasq//virbr0.macs", O_RDONLY) = 9
[pid  9358] openat(AT_FDCWD, "/var/lib/libvirt/dnsmasq//virbr0.status", O_RDONLY) = 8
[pid  9358] openat(AT_FDCWD, "/var/lib/libvirt/dnsmasq/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
[pid  9358] openat(AT_FDCWD, "/var/lib/libvirt/dnsmasq//virbr0.status", O_RDONLY) = 8
```
Now, repeat the same experiment, but add the second path to `LD_LIBRARY_PATH` (the actual value from `systemd show nscd`), e.g.
`LD_LIBRARY_PATH="/nix/store/gzvzqc3lyya4xwjrplmfk3x6l160rr62-libvirt-10.0.0/lib:/nix/store/xjiifrz7ha6s29gp0p0j3w0155phxmia-systemd-255.6/lib"` to the `nsncd` invocation.

This time, `grep` does not match any lines and `getent hosts debian11` does not return a result.

**Note:** If you pass `--service libvirt` (or similar) to `getent`, this will bypass the call to nscd and attempt to go to the libnss libraries directly, so this will always fail on NixOS (unless the needed shared libraries are in scope).

I do not know enough about the actual NSS mechanism inside glibc to understand why `libnss_libvirt.so.2` and `libnss_libvirt_guest.so.2` are not consulted.

Since `nsncd` does not do actual lookups, and only calls into glibc (`gethostbyname()` or such), this looks to me like a glibc issue, but this is currently out of my depth to analyze.

In any case, the NixOS feature as I think it was intended to work, does not, hence I think that this is a bug.

I'm happy to provide more details if needed.

### Notify maintainers

Sorry for notifying so many of you but this issue looks like it could be interconnected between several parts.

nixos/modules/virtualization/libvirtd.nix: @jchv

nixos/modules/config/nsswitch.nix: @dasJ

nsncd: @flokli  @picnoir

libvirt: @fpletz @globin @lovesegfault

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.05 (Uakari), 24.05.20240615.752c634`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/mcwr2j04fikfsrsaq76f4bviinvl6zql-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322022
