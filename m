From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] listmonk: 2.5.1 -> 3.0.0
Date: Wed, 06 Mar 2024 17:43:49 +0000
Message-ID: <286523.rc1514913084@nixpkgs.nixlore.dev>
In-Reply-To: <286523.patch.896a4d62d8c7@nixpkgs.nixlore.dev>
References: <286523@nixpkgs.nixlore.dev> <286523.patch.896a4d62d8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286523#discussion_r1514913084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -187,7 +187,11 @@ in {
>            # Indeed, it will try to create all the folders and realize one of them already exist.
>            # Therefore, we have to create it ourselves.
>            ''${pkgs.coreutils}/bin/mkdir -p "''${STATE_DIRECTORY}/listmonk/uploads"''
> -          "${cfg.package}/bin/listmonk --config ${cfgFile} --idempotent --install --upgrade --yes"
> +          # setup database if not already done
> +          "${cfg.package}/bin/listmonk --config ${cfgFile} --idempotent --install --yes"

We could use lib.getExe here
