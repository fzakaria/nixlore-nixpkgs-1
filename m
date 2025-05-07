From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: switch to tmpfiles
Date: Wed, 07 May 2025 13:42:01 +0000
Message-ID: <402646.rc2077668292@nixpkgs.nixlore.dev>
In-Reply-To: <402646.patch.5fffaee9e9f2@nixpkgs.nixlore.dev>
References: <402646@nixpkgs.nixlore.dev> <402646.patch.5fffaee9e9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402646#discussion_r2077668292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
> @@ -94,18 +97,45 @@ in
> [...]
>      systemd.services.oxidized = {
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>  
>        preStart = ''
> -        mkdir -p ${cfg.dataDir}/.config/oxidized
> -        ln -f -s ${cfg.routerDB} ${cfg.dataDir}/.config/oxidized/router.db
>          ln -f -s ${cfg.configFile} ${cfg.dataDir}/.config/oxidized/config

Wer can also so those with tmpfiles
