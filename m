From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Renovate service restart loop
Date: Thu, 21 Nov 2024 23:52:50 +0000
Message-ID: <358028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358028
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[The Renovate service is configured to restart on failure](https://github.com/NixOS/nixpkgs/blob/23e89b7da85c3640bbc2173fe04f4bd114342367/nixos/modules/services/misc/renovate.nix#L107). This is surprising, and could cause API throttling or infrastructure costs. This probably should be a one-shot service, especially when [`services.renovate.schedule`](https://search.nixos.org/options?channel=unstable&show=services.renovate.schedule&from=0&size=50&sort=relevance&type=packages&query=renovate) is set.

Ping @Scrumplex @NyCodeGHG 

### Steps to reproduce

Set `services.renovate.enable = true;` and start the service with world state such that it will fail to run every time.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241118.5083ec8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358028
