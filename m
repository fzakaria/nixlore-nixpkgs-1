From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archisteamfarm: don't use asf abbreviation for more clarity
Date: Fri, 29 Dec 2023 18:09:28 +0000
Message-ID: <272147.rc1438360136@nixpkgs.nixlore.dev>
In-Reply-To: <272147.rc1437737782@nixpkgs.nixlore.dev>
References: <272147@nixpkgs.nixlore.dev> <272147.rc1437737782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272147#discussion_r1438360136
X-GitHub-Login: SuperSandro2000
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

Tested on my deployment and it was a noop.
