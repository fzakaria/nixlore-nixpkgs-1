From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archisteamfarm: don't use asf abbreviation for more clarity
Date: Thu, 28 Dec 2023 15:31:47 +0000
Message-ID: <272147.rc1437737782@nixpkgs.nixlore.dev>
In-Reply-To: <272147.patch.6d1d912716d7@nixpkgs.nixlore.dev>
References: <272147@nixpkgs.nixlore.dev> <272147.patch.6d1d912716d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272147#discussion_r1437737782
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -163,29 +166,29 @@ in
> [...]
>          after = [ "network.target" ];
>          wantedBy = [ "multi-user.target" ];
>  
>          serviceConfig = mkMerge [
> -          (mkIf (cfg.dataDir == "/var/lib/asf") {
> -            StateDirectory = "asf";
> +          (mkIf (cfg.dataDir == stateDirectory) {
> +            StateDirectory = "archisteamfarm";

```suggestion
            StateDirectory = if lib.versionAtLeast config.system.stateVersion "24.05" then "archisteamfarm" else "asf";
```

or

```suggestion
            StateDirectory = lib.last (lib.splitString "/" stateDirectory);
```
