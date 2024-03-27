From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Wed, 27 Mar 2024 13:47:47 +0000
Message-ID: <286140.rc1541151630@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1541151630
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1378,6 +1403,10 @@ in
>            assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
>            message = "Invalid value given to the networking.hostId option.";
>          }
> +        {
> +          assertion = cfg.machineId == null || (stringLength cfg.machineId == 32 && isHexString cfg.machineId);
> +          message = "Invalid value given to the networking.machineId option.";

Checking if the ID is 32 characters and is a hexadecimal string is already done with the type (`type = types.nullOr (types.strMatching "[[:xdigit:]]{32}")`). However what is missing is to check if all the hexadecimal characters are lower-case (I proposed a change to the type to fix this) and if the ID is all zeros as the docs say.
```suggestion
          assertion = cfg.machineId == null || (cfg.machineId != "00000000000000000000000000000000");
          message = "The networking.machineId option must not be all zeros. Don't use the example literally. Instead generate a new random ID using openssl rand -hex 16";
```
