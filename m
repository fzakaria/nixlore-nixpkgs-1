From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ndppd race condition with network interface renaming
Date: Sat, 30 Nov 2024 12:20:47 +0000
Message-ID: <360393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360393
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The [*ndppd* module currently depends on *network-pre.target*](https://github.com/NixOS/nixpkgs/blob/73710fe751768edda8f5736bfb97aa8766574c4c/nixos/modules/services/networking/ndppd.nix#L166), however this is not sufficient to ensure that *nddpd.service* actually starts successfully.
A very common use-case of *ndppd* is to provide connectivity on internal bridges via routing in cases where the network is not properly set up for routing, but also to listen to interfaces which may still be subject to renaming during boot.
While bridges have the issue of potentially just not yet existing, network interfaces too may yet need to be renamed.
When using *systemd-networkd* for instance, the *network-pre.target* is scheduled **before** the networking service and accompanying auxiliary mechanics, which means that the interface does not exist when *ndppd* starts, which causes a failure.

relevant parts of a journal during boot
```text
ndppd[1179]: (notice) ndppd (NDP Proxy Daemon) version 0.2.4
ndppd[1179]: (notice) Using configuration file '/nix/store/9c0lg29h6sxpy027hdggazz8g4ili5yf-ndppd.conf'
systemd[1]: Starting Extra networking commands....
ndppd[1179]: (error) Failed to bind to interface 'enx0cc47acb0084'
systemd[1]: Starting Name Service Cache Daemon (nsncd)...
systemd[1]: ndppd.service: Main process exited, code=exited, status=255/EXCEPTION
systemd[1]: ndppd.service: Failed with result 'exit-code'.
systemd[1]: ndppd.service: Consumed 45ms CPU time, 3.5M memory peak, 2.6M read from disk.
nsncd[1237]: Nov 24 11:33:33.465 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s
systemd[1]: Finished Extra networking commands..
systemd[1]: Started Name Service Cache Daemon (nsncd).
systemd[1]: Reached target User and Group Name Lookups.
systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
kernel: cfg80211: Loading compiled-in X.509 certificates for regulatory database
kernel: ixgbe 0000:03:00.1: Multiqueue Enabled: Rx Queue count = 8, Tx Queue count = 8 XDP Queue count = 0
kernel: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
kernel: Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
kernel: ixgbe 0000:03:00.1: MAC: 5, PHY: 7, PBA No: 023B00-000
kernel: ixgbe 0000:03:00.1: 0c:c4:7a:cb:00:85
kernel: ixgbe 0000:03:00.1: Intel(R) 10 Gigabit Network Connection
dbus-daemon[1117]: [system] Activating via systemd: service name='org.freedesktop.machine1' unit='dbus-org.freedesktop.machine1.
systemd-networkd[1181]: lo: Link UP
kernel: ixgbe 0000:03:00.1 enx0cc47acb0085: renamed from eth1
systemd-networkd[1181]: lo: Gained carrier
systemd-networkd[1181]: Enumeration completed
systemd[1]: Started Network Configuration.
systemd[1]: Reached target Network.
systemd[1]: Starting Enable Persistent Storage in systemd-networkd...
systemd-networkd[1181]: eth1: Interface name change detected, renamed to enx0cc47acb0085.
kernel: ixgbe 0000:03:00.0 enx0cc47acb0084: renamed from eth0
systemd[1]: Starting Wait for Network to be Configured...
systemd-networkd[1181]: eth0: Interface name change detected, renamed to enx0cc47acb0084.
systemd-networkd-wait-online[1292]: Found link lo(1)
systemd-networkd-wait-online[1292]: Found link enx0cc47acb0084(2)
systemd-networkd-wait-online[1292]: Found link enx0cc47acb0085(3)
systemd-networkd-wait-online[1292]: enx0cc47acb0084: link has not yet been processed by udev: setup state is pending.
systemd[1]: Finished Enable Persistent Storage in systemd-networkd.
systemd-networkd[1181]: enx0cc47acb0084: Configuring with /etc/systemd/network/40-external.network.
systemd[1]: Started nullmailer.
kernel: pps pps0: new PPS source ptp0
kernel: ixgbe 0000:03:00.0: registered PHC device on enx0cc47acb0084
dbus-daemon[1117]: [system] Successfully activated service 'org.freedesktop.machine1'
systemd-networkd-wait-online[1292]: enx0cc47acb0084: link is being processed by networkd: setup state is configuring.
systemd-networkd-wait-online[1292]: enx0cc47acb0084: link is being processed by networkd: setup state is configuring.
systemd-networkd[1181]: enx0cc47acb0084: Link UP
```
All of this happens within about a second or so.
As you can see *systemd-networkd* waits for *udev* here, however *systemd-udev-trigger.service* has already started and finished by the time this snippet even begins.
On the other hand, *ndppd* tries to work with the interfaces as they are present before

## Steps To Reproduce

Steps to reproduce the behavior:

1. have *ndppd* listen on an interface that is being renamed during boot (e.g. via *systemd-networkd* configuration)
1. ndppd will fail (sometimes)

## Expected behavior

*ndppd* always starts after the interfaces are configured.
Ideally it would start *after* interfaces are configured, but *before* *network-online.target* (see below).

## Additional context

I am not 100% sure on what unit to depend here.
The [official systemd documentation on network targets](https://systemd.io/NETWORK_ONLINE/) does not hold up in practice for a lot of networking related services (if you want at least a dozen more examples feel free to ask).
However looking at the *networkd* ordering:
```console
% systemctl show systemd-networkd.service -p Before,After
Before=network.target shutdown.target systemd-networkd-persistent-storage.service multi-user.target systemd-networkd-wait-online.service initrd-switch-root.target
After=systemd-sysusers.service "run-credentials-systemd\\x2dnetworkd.service.mount" network-pre.target -.mount system.slice systemd-networkd.socket systemd-journald.socket systemd-udevd.service systemd-sysctl.service
```
I think that *network.target* would be more suitable (which goes entirely against said documentation) since it starts after *networkd*, which presumably (being a `Type=notify-reload`) is marked as active/running as soon as it has actually created the necessary network interfaces (a lot of assumptions here, and knowing how well designed *networkd* is for actual network related stuff I wouldn't bet on it).
Either way, *network.target* would mean that at the very least a very common network service has already started if it is configured and may have already created bridges and other virtual interfaces before *ndppd* starts.
Note also that this is what [the upstream unit](https://github.com/DanielAdolfsson/ndppd/blob/4f0301f94345c92b723392ed2d73f04f910e6c30/ndppd.service#L3) uses, which was removed in 2746973061f8e62c4decdf8e131c7db06f5c511f.

An alternative would be *network-online.target*, however I can imagine that some services may depend on *nddpd* running already (when it is required for outgoing traffic to work) and therefore there being an implicit assumption that *network-online.target* includes necessary NDP shenanigans.

Also for anyone who might say "but why use *nddpd* if *systemd-networkd* can also do NDP proxying": because *systemd-networkd* cannot do so for networks, only hosts, thus not being suitable for a wide range of tasks (any task where the exact list of IPs is not known beforehand, so pretty much any use with something like *Incus* or dynamic *nixos-containers*).

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1-pre20241019-0d55205
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/as91jvwsr3vy8ahr9lqqvjfzfl2z336g-lix-2.91.1-pre20241019-0d55205/share`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`

## Notify maintainers

Last two who seemed to touch this file:

- @fpletz
- @mmilata

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360393
