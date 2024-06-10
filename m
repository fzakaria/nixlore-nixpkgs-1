From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Mon, 10 Jun 2024 16:55:10 +0000
Message-ID: <274052.rc1633557210@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1632372715@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1632372715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1633557210
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,306 @@
> [...]
> +            description = ''
> +              If `true`, the bot will only autojoin rooms if the user is a manager.
> +            '';
> +          };
> +
> +          automaticallyRedactForReasons = lib.mkOption {
> +            type = lib.types.listOf lib.types.str;
> +            default = [ ];

Could probably set this to `null` instead, no? (and set defaultText to say itll use pustream defaults)
if im not mistaken the current default would unset the upstream defaulst, whereas omitting it in the generated config completely would use the defaults (as the config is merged into upstream defaults at runtime)
