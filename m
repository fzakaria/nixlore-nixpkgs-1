From: "covercash2" <covercash2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug in Adguard Home host/port configuration
Date: Mon, 17 Feb 2025 20:48:33 +0000
Message-ID: <382926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382926
X-GitHub-Login: covercash2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/d74a2335ac9c133d6bbec9fc98d91a77f1604c1f/nixos/modules/services/networking/adguardhome.nix#L36

https://github.com/NixOS/nixpkgs/blob/d74a2335ac9c133d6bbec9fc98d91a77f1604c1f/nixos/modules/services/networking/adguardhome.nix#L21C1-L36C12

If the `services.adguard.settings` object is `null` then the `host` and `port` options are ignored completely, binding to port 80 instead of the default 3000, which, as you might imagine, can cause some frustration. 

my workaround:

```nix
services.adguardhome = {
  enable = true;
  openFirewall = true;
  mutableSettings = true;
  port = 3000; # this is the default port, as an example
  settings = {}; # this is the workaround
};
```

an empty `settings` object can be added such that the false branch of `if (cfg.settings != null)` cannot be reached. i believe the idiomatic thing to do would be to return the empty object, `{}`, in the upstream code rather than require that downstream.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382926
