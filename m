From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 05 Jan 2024 10:24:38 +0000
Message-ID: <278454.rc1442711740@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1442711740
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,145 @@
> [...]
> +      DEFAULT_GROUP = lib.mkDefault "Home";
> +      DEFAULT_EMAIL = lib.mkDefault "changeme@example.com";
> +      DEFAULT_PASSWORD = lib.mkDefault "MyPassword";
> +      ALLOW_SIGNUP = lib.mkDefault "true";
> +
> +      API_DOCS = lib.mkDefault "False";
> +
> +      TOKEN_TIME = lib.mkDefault 24;

I also think those aren't really necessary, as they have default values in the app. We should really only define the ones that _need_ to be defined by the module, the rest should be taken care of by `extraConfig` if the user wants to override them.
