From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feat: Support multiple FRP instances / arbitrary config path
Date: Thu, 29 Aug 2024 23:24:38 +0000
Message-ID: <338277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338277
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current implementation of the FRP module only supports one instance at a time. Depending on the use case, it is often desirable to have more than one FRP instance. This is useful e.g. if you are reverse tunneling encrypted traffic between multiple servers to combine the traffic into one frontend, or if you need to chain multiple FRP client/FRP server together on one device, etc.

I therefore suggest implementing a multi-instance module, such as in the [WordPress module](https://search.nixos.org/options?channel=24.05&show=services.wordpress.sites.%3Cname%3E&from=0&size=50&sort=relevance).  For convienence, the implementation for that can be found [here](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/web-apps/wordpress.nix).

On a side note (perhaps off-topic) it would probably also be wise to provide an override mechanism that lets you pass in an arbitrary config path instead of configuring with the `services.frp.settings`. This is useful for a number of reasons, one of which is that FRP currently [offers no ability to separate secrets from config](https://github.com/fatedier/frp/issues/4353), which means the user has to use something like a [sops-nix template](https://github.com/Mic92/sops-nix) if they want to avoid leaking the token into the Nix store. For precedence on this API, see e.g. [services.caddy.configFile](https://search.nixos.org/options?channel=24.05&show=services.caddy.configFile&from=0&size=50&sort=relevance&type=packages&query=caddy).

Relevant to: @zaldnoay

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338277
