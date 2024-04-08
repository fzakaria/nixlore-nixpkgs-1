From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Mon, 08 Apr 2024 09:47:37 +0000
Message-ID: <301771.rc1555539685@nixpkgs.nixlore.dev>
In-Reply-To: <301771.patch.789684ad02f7@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev> <301771.patch.789684ad02f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#discussion_r1555539685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -134,6 +134,17 @@ in
>        description = lib.mdDoc "Whether all users can write to the consumption dir.";
>      };
>  
> +    createDirs = mkOption {

I would recommend instead to use mkForce for the specific paths in tmpfilesd as this option is very specific to your exact setup and not generally useful IMO.
