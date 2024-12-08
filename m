From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update NixOS Module evremap
Date: Sun, 08 Dec 2024 22:15:15 +0000
Message-ID: <362661.rc1875062168@nixpkgs.nixlore.dev>
In-Reply-To: <362661.rc1875040162@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev> <362661.rc1875040162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661#discussion_r1875062168
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
> @@ -117,7 +129,9 @@ in
>        description = "evremap - keyboard input remapper";
>        wantedBy = [ "multi-user.target" ];
>  
> -      script = "${lib.getExe pkgs.evremap} remap ${format.generate "evremap.toml" cfg.settings}";
> +      script = "${lib.getExe pkgs.evremap} remap ${
> +        format.generate "evremap.toml" (lib.attrsets.filterAttrs (n: v: v != null) cfg.settings)

Oh I intended to mean to move the generated `evremap.toml` derivation out, and name it something like `configFile`, and leaving the script where it is
