From: "jeslinmx" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termshark doesn't use dumpcap wrapper from wireshark module (?)
Date: Mon, 24 Jun 2024 07:20:36 +0000
Message-ID: <322121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322121
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

termshark fails to run.
```
> termshark
(The termshark UI will start when packets are detected on wlp0s20f3...)
Cannot capture on device wlp0s20f3: exit status 1 (exit code 1)
Standard error stream from /etc/profiles/per-user/jeslinmx/bin/termshark:
------
Starting termshark's custom live capture procedure.
Trying dumpcap command /nix/store/9qk7bskvl01z4b1y531r5yqrs398rzxh-wireshark-cli-4.2.5/bin/dumpcap -i wlp0s20f3 -a duration:1
Capturing on 'wlp0s20f3'
dumpcap: You do not have permission to capture on device "wlp0s20f3".
(socket: Operation not permitted)
Please check to make sure you have sufficient permissions.

[boilerplate instructions for Ubuntu truncated]

Retrying with capture command [/nix/store/9qk7bskvl01z4b1y531r5yqrs398rzxh-wireshark-cli-4.2.5/bin/tshark -i wlp0s20f3 -a duration:1]
Capturing on 'wlp0s20f3'
tshark: You do not have permission to capture on device "wlp0s20f3".
(socket: Operation not permitted)
Please check to make sure you have sufficient permissions.

[boilerplate instructions for Ubuntu truncated]

------
You might need: sudo setcap cap_net_raw,cap_net_admin+eip /etc/profiles/per-user/jeslinmx/bin/termshark
Or try running with sudo or as root.
See https://termshark.io/no-root for more info.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `programs.wireshark.enable = true;`
2. `environment.systemPackages = [ pkgs.termshark ];` or `home.packages = [ pkgs.termshark ];` (same error occurs either way)
3. `termshark` fails as it runs `dumpcap` and `tshark` from the nix store

### Expected behavior
`termshark` calls the wrapped dumpcap in `/run/wrappers/bin/` (or whatever `security.wrapperDir` is set to) and runs successfully under a normal user (in the `wireshark` group).

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Only wrapped dumpcap has the necessary capabilities:
```
> for cmd in termshark tshark dumpcap; getcap -v (readlink -f (which $cmd)); end
/nix/store/psa5sfp95rdk6fnsgqzvbnsnkkp213p0-termshark-2.4.0/bin/termshark
/nix/store/9qk7bskvl01z4b1y531r5yqrs398rzxh-wireshark-cli-4.2.5/bin/tshark
/run/wrappers/wrappers.sl9VzvkfV4/dumpcap cap_setpcap,cap_net_admin,cap_net_raw=eip
```
And indeed the wrapped dumpcap placed in $PATH by `programs.wireshark` works:
```
> dumpcap -i wlp0s20f3 -a duration:1
Capturing on 'wlp0s20f3'
File: /tmp/wireshark_wlp0s20f3O6IKP2.pcapng
Packets captured: 2
Packets received/dropped on interface 'wlp0s20f3': 2/0 (pcap:0/dumpcap:0/flushed:0/ps_ifdrop:0) (100.0%)
```
The raw dumpcap binary [from the wireshark-cli package](https://github.com/NixOS/nixpkgs/blob/e2dd4e18cc1c7314e24154331bae07df76eb582f/pkgs/tools/networking/termshark/default.nix#L21C3-L23C6) in the nix store which termshark attempts to run does not.
```
> /nix/store/9qk7bskvl01z4b1y531r5yqrs398rzxh-wireshark-cli-4.2.5/bin/dumpcap -i wlp0s20f3 -a duration:1
Capturing on 'wlp0s20f3'
dumpcap: You do not have permission to capture on device "wlp0s20f3".
...

> getcap -v /nix/store/9qk7bskvl01z4b1y531r5yqrs398rzxh-wireshark-cli-4.2.5/bin/dumpcap
/nix/store/9qk7bskvl01z4b1y531r5yqrs398rzxh-wireshark-cli-4.2.5/bin/dumpcap
```
(note that the dumpcap call is directly copied from the termshark output)

Directly running tshark from the wireshark-cli package works, despite it not having the capabilities (presumably it's deferring to the wrapped dumpcap?), yet strangely it doesn't work when termshark calls it (note again that this command is copied from the termshark output)
```
> /nix/store/9qk7bskvl01z4b1y531r5yqrs398rzxh-wireshark-cli-4.2.5/bin/tshark -i wlp0s20f3 -a duration:1
Capturing on 'wlp0s20f3'
    1 0.000000000 10.1.128.192 → 10.1.255.255 UDP 77 51937 → 15600 Len=35
...
```
I'm not entirely sure if my mental model of this issue is correct thanks to that last confusing bit, but this has been my thought process in debugging this issue so far.

### Notify maintainers

@winpat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240529.ad57eef`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322121
