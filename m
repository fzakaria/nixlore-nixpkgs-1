From: "jakkunight" <jakkunight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change `services.strongswan-swanctl.swanctl.includes` option to list of strings
Date: Thu, 03 Jul 2025 17:52:36 +0000
Message-ID: <422166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422166
X-GitHub-Login: jakkunight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option: [`services.strongswan-swanctl.swanctl.includes`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/strongswan-swanctl/module.nix) with type `listOf path`, can be used to "add secrets from outside the `/nix/store`". But the current type does not allow to read any path that does not end in the `/nix/store` (`/etc`, `/var`, `/home/user`...) and forces you to put your secrets into the configuration repo, which can lead to leaked secrets, or the `/nix/store`, which is a security risk.

Is it possible to change the type to `listOf nonEmptyStr` or something similar instead?

The downside would be that there will be issues if the file does not exists at runtime, but secrets can be actually generated and deployed with tools like [sops-nix](https://github.com/Mic92/sops-nix) or agenix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422166
