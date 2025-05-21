From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 12:23:09 +0000
Message-ID: <409314.rc2100152997@nixpkgs.nixlore.dev>
In-Reply-To: <409314.rc2100130846@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.rc2100130846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2100152997
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -227,7 +243,10 @@ in
>          "${cfg.dataDir}/templates"."L+" = settings // {
>            argument = "${cfg.package}/share/templates";
>          };
> -        "${cfg.settings.storage.root}"."d" = settings;
> +        "${cfg.dataDir}/static"."C" = settings // {
> +          argument = "${cfg.package}/share/static";

You're right, I don't think it will be updated. I encountered this sort of thing [once before](https://github.com/ngi-nix/ngipkgs/blob/f9aa86b77d5eb7e3e56802abf6c32e97c5749510/projects/Openfire/module.nix#L112) and can probably do something similar where the `static_dir` will essentially be deleted and re-copied when the version changes. I'm curious if there any better ways, though.
