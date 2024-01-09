From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archisteamfarm: don't use asf abbreviation for more clarity
Date: Tue, 09 Jan 2024 02:12:27 +0000
Message-ID: <272147.rc1445555441@nixpkgs.nixlore.dev>
In-Reply-To: <272147.patch.6d1d912716d7@nixpkgs.nixlore.dev>
References: <272147@nixpkgs.nixlore.dev> <272147.patch.6d1d912716d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272147#discussion_r1445555441
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -161,31 +161,33 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    # TODO: drop with 24.11
> +    services.archisteamfarm.dataDir = lib.mkIf (lib.versionAtLeast config.system.stateVersion "24.05") "/var/lib/asf";

```suggestion
    services.archisteamfarm.dataDir = mkIf (lib.versionAtLeast config.system.stateVersion "24.05") (mkDefault "/var/lib/asf");
```
Use `mkDefault` so that preexisting configs configs that override dataDir continue to function.
Also removed the `lib.` as the file already contains a `with lib;` at the top.
