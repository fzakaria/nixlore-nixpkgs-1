From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archisteamfarm: allow bots.*.passwordFile to be null
Date: Fri, 02 Feb 2024 10:00:13 +0000
Message-ID: <284978.rc1475831003@nixpkgs.nixlore.dev>
In-Reply-To: <284978.patch.d14dac5cde10@nixpkgs.nixlore.dev>
References: <284978@nixpkgs.nixlore.dev> <284978.patch.d14dac5cde10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284978#discussion_r1475831003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -127,7 +128,8 @@ in
>              default = "";
>            };
>            passwordFile = lib.mkOption {
> -            type = lib.types.path;
> +            type = with lib.types; nullOr path;
> +            default = null;
>              description = lib.mdDoc "Path to a file containing the password. The file must be readable by the `archisteamfarm` user/group.";

Should mention here that if it is left null, the password is expected to be set via the webui.
