From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: allow interval to be list of strings
Date: Mon, 10 Mar 2025 23:00:54 +0000
Message-ID: <344355.rc1988131483@nixpkgs.nixlore.dev>
In-Reply-To: <344355.patch.71967c47e54c@nixpkgs.nixlore.dev>
References: <344355@nixpkgs.nixlore.dev> <344355.patch.71967c47e54c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344355#discussion_r1988131483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -87,7 +87,7 @@ in
>      package = lib.mkPackageOption pkgs "sanoid" {};
>  
>      interval = lib.mkOption {
> -      type = lib.types.str;
> +      type = with lib.types; either str (listOf str);
>        default = "hourly";
>        example = "*-*-* *:15:00";
>        description = ''

Should we update the description to mention what the list means?
