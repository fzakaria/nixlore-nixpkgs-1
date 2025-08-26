From: "sector1209" <sector1209@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/onlyoffice: web access leads to welcome 404
Date: Tue, 26 Aug 2025 19:02:09 +0000
Message-ID: <401690.c3225380637@nixpkgs.nixlore.dev>
In-Reply-To: <401690@nixpkgs.nixlore.dev>
References: <401690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401690#issuecomment-3225380637
X-GitHub-Login: sector1209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the collision is caused by them both trying to set `services.nginx.virtualHosts.${cfg.hostName}`
> 
> [nixpkgs/nixos/modules/services/web-apps/onlyoffice.nix](https://github.com/NixOS/nixpkgs/blob/1a29a2f41e34a042058ef007d0c5e4eb0335c888/nixos/modules/services/web-apps/onlyoffice.nix#L107)
> 
> Line 107 in [1a29a2f](/NixOS/nixpkgs/commit/1a29a2f41e34a042058ef007d0c5e4eb0335c888)
>  virtualHosts.${cfg.hostname} = { 
> 
> [nixpkgs/nixos/modules/services/web-apps/nextcloud.nix](https://github.com/NixOS/nixpkgs/blob/1a29a2f41e34a042058ef007d0c5e4eb0335c888/nixos/modules/services/web-apps/nextcloud.nix#L1434)
> 
> Line 1434 in [1a29a2f](/NixOS/nixpkgs/commit/1a29a2f41e34a042058ef007d0c5e4eb0335c888)
>  services.nginx.virtualHosts.${cfg.hostName} = { 
> 
> setting `services.onlyoffice.hostname = "sonethingrandom";` fixes the collision. How is this usually handled? I can't imagine this is the first time two packages have wanted to use nginx at the same time

In NixOS modules, `cfg` is often assigned as shorthand for the module itself, using the `let ... in` syntax. For example in the Onlyoffice module:
https://github.com/NixOS/nixpkgs/blob/1a29a2f41e34a042058ef007d0c5e4eb0335c888/nixos/modules/services/web-apps/onlyoffice.nix#L9
and in the Nextcloud module:
https://github.com/NixOS/nixpkgs/blob/1a29a2f41e34a042058ef007d0c5e4eb0335c888/nixos/modules/services/web-apps/nextcloud.nix#L8
The `let ... in` assignments only apply in the scope of the module, so this shouldn't be a cause of conflicts between modules.
