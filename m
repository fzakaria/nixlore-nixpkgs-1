From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: Add `environmentFile` option
Date: Thu, 15 Aug 2024 12:51:11 +0000
Message-ID: <334830.rc1718358859@nixpkgs.nixlore.dev>
In-Reply-To: <334830.rc1718315214@nixpkgs.nixlore.dev>
References: <334830@nixpkgs.nixlore.dev> <334830.rc1718315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334830#discussion_r1718358859
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
> @@ -83,6 +94,7 @@ in
>  
>        serviceConfig = {
>          ExecStart = "${lib.getExe cfg.package} serve --host ${cfg.host} --port ${toString cfg.port}";
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;

I cargo culted this line from:

https://github.com/NixOS/nixpkgs/blob/bc4272b10c3715186c05c5fc2f33f575d123ec8a/nixos/modules/services/web-apps/ocis.nix#L167

And the tests for Open WebUI do show that this code seems to work.

Out of interest, I tried to dig into why it works. However, the systemd code is rather *obtuse*. My theory is that this bit handles wrapping values in lists if they aren't already:

https://github.com/NixOS/nixpkgs/blob/bc4272b10c3715186c05c5fc2f33f575d123ec8a/nixos/lib/systemd-lib.nix#L241-L247
