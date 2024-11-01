From: "amirsalarsafaei" <amirsalarsafaei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhcpcd is not permitted to reload
Date: Fri, 01 Nov 2024 15:13:01 +0000
Message-ID: <352891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352891
X-GitHub-Login: amirsalarsafaei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dhcpcd doesn't have the required permissions to reload. Upon resuming from suspension, I noticed the journal log which indicated that the service has failed to reload:
```
Nov 01 18:26:46 amirsalar dhcpcd[129277]: kill: Operation not permitted
Nov 01 18:26:46 amirsalar systemd[1]: dhcpcd.service: Control process exited, code=exited, status=1/FAILURE
Nov 01 18:26:46 amirsalar systemd[1]: Reload failed for DHCP Client.
```
I remedied the situation by adding `CAP_KILL` to capability bounding set. If the solution seems adequate to the maintainers, I'll be happy to draft a PR.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install the service
2. try to reload it  using `systemctl reload dhcpcd.service` ( I came across it in the post-resume service)

### Expected behavior
The service won't be able to reload due to insufficient permissions.

### Metadata

system: "aarch64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.8, channels(root): "home-manager-24.05.tar.gz, nixos", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352891
