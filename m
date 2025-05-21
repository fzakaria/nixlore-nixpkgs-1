From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 12:27:45 +0000
Message-ID: <409314.rc2100163250@nixpkgs.nixlore.dev>
In-Reply-To: <409314.rc2100130846@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.rc2100130846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2100163250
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

We could alternatively discuss this with upstream before we do something like this and make `static_dir` really static, then we can just point it to the nix store without having to complicate things.
