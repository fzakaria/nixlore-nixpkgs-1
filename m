From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: gpsd (socket path)
Date: Wed, 26 Mar 2025 19:38:53 +0000
Message-ID: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fedcba

### Introduction

Building **gpsd** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A gpsd && nix-build '<nixpkgs>' -A gpsd --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#gpsd && nix build nixpkgs#gpsd --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A gpsd)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#gpsd)
```
### Diffoscope log
```console
--- /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25
+++ /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25.check/
│   --- /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25/bin
├── +++ /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25.check/bin
│ │   --- /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25/bin/gpsd
│ ├── +++ /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25.check/bin/gpsd
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -478,15 +478,15 @@
│ │ │  foreground
│ │ │  listenany
│ │ │  readonly
│ │ │  sockfile
│ │ │  GPSD_SHM_KEY
│ │ │  SHM: shmat failed: %s(%d)
│ │ │  SHM: atexit() failed: %s(%d)
│ │ │ +/run/%s%s.sock
│ │ │ -/var/run/%s%s.sock
│ │ │  /tmp/%s%s.sock
│ │ │  NTP: chrony_send(%d) %s(%d)
│ │ │  accepted
│ │ │  accepted chrony sock
│ │ │  skipped ship_to_ntp=0
│ │ │  chrony.clk.
│ │ │  /dev/ttyAMA0
│ │ │ │ +ListenStream=/run/gpsd.sock
│ │ │ │ -ListenStream=/var/run/gpsd.sock
│ │ │ │  ListenStream=[::1]:2947
│ │ │ │  ListenStream=127.0.0.1:2947
│ │ │ │  # To allow gpsd remote access, start gpsd with the -G option and
│ │ │ │  # uncomment the next two lines:
│ │ │ │  # ListenStream=[::]:2947
│ │ │ │  # ListenStream=0.0.0.0:2947
│ │ │ │  SocketMode=0600
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │  
│ │ │ │ │ +  Size: 374          Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │ -  Size: 378          Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │  Device: 254,0        Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │  
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │   --- /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25/lib/systemd/system/gpsdctl@.service
│ │ │ ├── +++ /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25.check/lib/systemd/system/gpsdctl@.service
│ │ │ │ @@ -2,13 +2,13 @@
│ │ │ │  Description=Manage %I for GPS daemon
│ │ │ │  Requires=gpsd.socket
│ │ │ │  BindsTo=dev-%i.device
│ │ │ │  After=dev-%i.device
│ │ │ │  
│ │ │ │  [Service]
│ │ │ │  Type=oneshot
│ │ │ │ +Environment="GPSD_SOCKET=/run/gpsd.sock"
│ │ │ │ -Environment="GPSD_SOCKET=/var/run/gpsd.sock"
│ │ │ │  EnvironmentFile=-/etc/default/gpsd
│ │ │ │  EnvironmentFile=-/etc/sysconfig/gpsd
│ │ │ │  RemainAfterExit=yes
│ │ │ │  ExecStart=/bin/sh -c "[ \"$USBAUTO\" = true ] && /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25/sbin/gpsdctl add /dev/%I || :"
│ │ │ │  ExecStop=/bin/sh -c "[ \"$USBAUTO\" = true ] && /nix/store/v61r8n74bcc6ym41ikxy0xgyqpyk2c2s-gpsd-3.25/sbin/gpsdctl remove /dev/%I || :"
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │  
│ │ │ │ │ +  Size: 534          Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │ -  Size: 538          Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │  Device: 254,0        Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │  
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
Full diffscope at https://reproducible.nixos.org/diffoscope/gpsd-fedcba/

### Notify maintainers

@bjornfor @rasendubi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393480
