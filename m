From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:31:44 +0000
Message-ID: <353651.rc1871708043@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871642273@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871642273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871708043
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +    # DynamicUser requires both user and group to exist or both not to exist.
> +    # If we're configured to run under a different user or group, ensure
> +    # the other default exists.
> +    users =
> +      lib.mkIf
> +        (
> +          cfg.settings.global.unix_socket_path != null || cfg.group != defaultGroup || cfg.user != defaultUser

No, the logic is: if one of the two has been changed, create the other as DynamicUser will only create them if both don't exist.
