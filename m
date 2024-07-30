From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual dhcpcd invocation
Date: Tue, 30 Jul 2024 06:23:07 +0000
Message-ID: <331021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331021
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a system that depending on dynamic boot configuration may or may not use DHCP, so I don't want dhcp to start at boot.  Unless I enable `useDHCP` globally or for at least one interface, none of the `dhcpcd` configuration is generated.  Complicating matters, if I have `networkd` enabled this also enables `dhcp` via networkd, which can't be easily disabled separately from the rest of the network files matching the interface.

If `dhcpcd.enable` is set, would it be reasonable to generate the configuration files regardless of the state of `useDHCP`? Otherwise I need to duplicate a significant portion of code from `dhcpcd.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331021
