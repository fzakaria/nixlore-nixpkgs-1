From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 12:09:21 +0000
Message-ID: <409314.rc2100125167@nixpkgs.nixlore.dev>
In-Reply-To: <409314.rc2099852199@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.rc2099852199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2100125167
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -67,6 +67,22 @@ in
> [...]
> +                defaultText = lib.literalExpression ''
> +                  "''${config.services.omnom.dataDir}/templates"
> +                '';
> +                description = "Where templates are stored.";
> +              };
> +              static_dir = lib.mkOption {
> +                type = lib.types.path;
> +                default = "${cfg.dataDir}/static";

> That's horrifying

Yeah, I think that we should iterate over this with upstream and improve it in the future.

> What about `template_dir`? Does it write there too?

No, the `template_dir` is fine.
