From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Tue, 12 Nov 2024 17:46:01 +0000
Message-ID: <351933.rc1838530252@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.a5e0fd7bc444@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.a5e0fd7bc444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1838530252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/marytts.nix b/nixos/modules/services/audio/marytts.nix
> @@ -0,0 +1,175 @@
> [...]
> +      }}";
> +
> +      "${maryBase}/user-dictionaries"."L+".argument = "${pkgs.symlinkJoin {
> +        name = "marytts-user-dictionaries";
> +
> +        # Put user paths before default ones so that user ones have priority
> +        paths = cfg.userDictionaries ++ [ "${pkgs.marytts}/user-dictionaries" ];
> +      }}";

```suggestion
      "${maryBase}/user-dictionaries"."L+".argument = pkgs.symlinkJoin {
        name = "marytts-user-dictionaries";

        # Put user paths before default ones so that user ones have priority
        paths = cfg.userDictionaries ++ [ "${pkgs.marytts}/user-dictionaries" ];
      };
```
