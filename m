From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: switch to nginx
Date: Mon, 08 Jul 2024 23:02:43 +0000
Message-ID: <325665.rc1669423388@nixpkgs.nixlore.dev>
In-Reply-To: <325665.patch.d4cb3a6b5e42@nixpkgs.nixlore.dev>
References: <325665@nixpkgs.nixlore.dev> <325665.patch.d4cb3a6b5e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325665#discussion_r1669423388
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -27,6 +27,7 @@ let
>            ]
>          ]
>        );
> +      return json_decode('${builtins.toJSON cfg.config}', true);

That looks wrong
