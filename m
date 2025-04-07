From: "irisjae" <irisjae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kea: Kea does not behave gracefully without networkd
Date: Mon, 07 Apr 2025 11:38:45 +0000
Message-ID: <396806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396806
X-GitHub-Login: irisjae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Kea does not take network interfaces not having started before itself well. I was using `networking.*` without networkd and added a Kea server, and after a reboot, it never functions properly by itself. Kea logs tell us the following:
```
... WARN [kea-dhcp4.dhcpsrv/....] DHCPSRV_OPEN_SOCKET_FAIL failed to open socket: the interface end0 is not running
...
... WARN [kea-dhcp4.dhcpsrv/....] DHCPSRV_NO_SOCKETS_OPEN no interface configured to listen to DHCP traffic
```
Although kea is active(running), it sits idle, doing nothing. If we restart it manually, it does work properly (since my network interface has started in the meantime). The only problem is that Kea did not wait until its network interface was up.

In the kea service [definition](https://github.com/NixOS/nixpkgs/blob/d9d87c51960050e89c79e4025082ed965e770d68/nixos/modules/services/networking/kea.nix), it can be seen that kea does wait for the network-online.target before the service starts. However, this does nothing unless we use networkd and ask networkd to configure the interfaces that Kea waits on.

### Steps to reproduce

Some Kea config plus don't use networkd, then reboot.
```
# dont set networking.useNetworkd
kea .dhcp4 = 
	{
	enable = true;
	settings = 
		{
		interfaces-config = { interfaces = [ "<your interface>" ]; };
		lease-database = 
			{
			name = "/var/lib/kea/dhcp4.leases";
			persist = true;
			type = "memfile";
			}
			;
		rebind-timer = 2000;
		renew-timer = 1000;
		subnet4 = 
			[
			{
			id = 1;
			pools = [ { pool = "198.9.6.5 - 198.9.6.255"; } ];
			subnet = "198.9.6.4/24";
			}
			];
		valid-lifetime = 4000;
		}
		;
	}
	;
```
### Expected behaviour

Kea works on boot, or I get an error/warning message when I build the config without networkd

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

.

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396806
