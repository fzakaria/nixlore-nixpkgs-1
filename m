From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] filebrowser: 2.23.0 -> 2.28.0, add service module
Date: Thu, 25 Apr 2024 20:43:41 +0000
Message-ID: <289750.rc1580102638@nixpkgs.nixlore.dev>
In-Reply-To: <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev> <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750#discussion_r1580102638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,181 @@
> [...]
> +let
> +  inherit (lib) generators types hasPrefix literalExpression mkEnableOption mkIf
> +                mkOption mkPackageOption optional optionalAttrs;
> +
> +  cfg = config.services.filebrowser;
> +  enableDynamicUser =
> +    assert cfg.user != "filebrowser" -> cfg.group != "filebrowser";
> +    cfg.user == "filebrowser";

I find it kinda strange and unexpected that DynamicUser gets disabled when the user and group settings are changed.
