From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: support specifiying --allow-client-id
Date: Tue, 04 Feb 2025 08:47:07 +0000
Message-ID: <374939.rc1940740973@nixpkgs.nixlore.dev>
In-Reply-To: <374939.rc1940435101@nixpkgs.nixlore.dev>
References: <374939@nixpkgs.nixlore.dev> <374939.rc1940435101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374939#discussion_r1940740973
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -45,6 +45,11 @@ in
>          default = 14;
>        };
>      };
> +    allow-client-ids = lib.mkOption {
> +      description = "Client IDs to allow to connect";
> +      type = types.listOf types.str;

> Maybe use one of integer types instead of `str`.

Are you sure about that? I didn't manage to figure it out myself from reading:

- https://github.com/GothenburgBitFactory/taskchampion-sync-server/pull/62
