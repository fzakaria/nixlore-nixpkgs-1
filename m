From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 11:47:32 +0000
Message-ID: <345940.rc1786085308@nixpkgs.nixlore.dev>
In-Reply-To: <345940.rc1784921522@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.rc1784921522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786085308
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,207 @@
> [...]
> +      createDB = mkEnableOption "the automatic creation of the database for authentik." // {
> +        default = true;
> +      };
> +      name = mkOption {
> +        type = types.str;
> +        default = "authentik";
> +        description = "The name of the authentik database.";
> +      };

Because otherwise the Postgres module is going to complain about not having matching user and database names, so having the authentik module itself complain would make it more explicit to the user what the issue is.
