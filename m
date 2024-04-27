From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sat, 27 Apr 2024 08:00:44 +0000
Message-ID: <307132.rc1581754658@nixpkgs.nixlore.dev>
In-Reply-To: <307132.rc1581754533@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev> <307132.rc1581754533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#discussion_r1581754658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vtune.nix b/nixos/modules/programs/vtune.nix
> @@ -0,0 +1,76 @@
> [...]
> +      (mkIf (cfg.package != null) { environment.systemPackages = [ cfg.package ]; })
> +
> +      (mkIf (cfg.modulePackage != null) {
> +        boot.extraModulePackages = [ cfg.modulePackage ];
> +
> +        environment.systemPackages = [ cfg.modulePackage ];
> +
> +        users.groups.vtune.gid = config.ids.gids.vtune;

Usually this would be enough for simple groups like this:

```suggestion
        users.groups.vtune = {};
```
