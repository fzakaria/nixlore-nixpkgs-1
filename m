From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sat, 27 Apr 2024 15:31:28 +0000
Message-ID: <307132.rc1581847585@nixpkgs.nixlore.dev>
In-Reply-To: <307132.rc1581754533@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev> <307132.rc1581754533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#discussion_r1581847585
X-GitHub-Login: xzfc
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

Yes, it's for `/dev/{pax,sep5,socperf3}`.
Pushed an update.
