From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.unpoller: remove `with lib;`
Date: Mon, 02 Sep 2024 22:29:27 +0000
Message-ID: <339094.rc1741270639@nixpkgs.nixlore.dev>
In-Reply-To: <339094.patch.f57a18881940@nixpkgs.nixlore.dev>
References: <339094@nixpkgs.nixlore.dev> <339094.patch.f57a18881940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339094#discussion_r1741270639
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unpoller.nix b/nixos/modules/services/monitoring/unpoller.nix
> @@ -284,18 +281,18 @@ in {
> [...]
> +      controllers = lib.mkOption {
> +        type = with lib.types; listOf (submodule { options = controllerOptions; });
>          default = [];
>          description = ''
>            List of Unifi controllers to poll. Use defaults if empty.
>          '';
> -        apply = map (flip removeAttrs [ "_module" ]);
> +        apply = map (lib.flip removeAttrs [ "_module" ]);

TIL that `removeAttrs`, along with `map`, is in the prelude.
