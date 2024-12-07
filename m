From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/writefreely: add `services.writefreely.oauth` options
Date: Sat, 07 Dec 2024 21:36:04 +0000
Message-ID: <319138.rc1874567379@nixpkgs.nixlore.dev>
In-Reply-To: <319138.patch.c4081548ce83@nixpkgs.nixlore.dev>
References: <319138@nixpkgs.nixlore.dev> <319138.patch.c4081548ce83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319138#discussion_r1874567379
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
> @@ -89,9 +107,14 @@ let
>        optionalString (cfg.database.passwordFile != null)
>        "$(head -n1 ${cfg.database.passwordFile})"
>      }
> +    oauth_client_secret=${

It may make more sense to only include the logic for writing the parity secret if the user has enabled the feature. We probably don't need to have this and the associated sed invocation in the script unless there is a secret to write.
