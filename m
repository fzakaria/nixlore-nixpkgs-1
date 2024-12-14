From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 14 Dec 2024 09:39:02 +0000
Message-ID: <353651.rc1884998299@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871642273@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871642273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1884998299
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

> They explicitly prevent creating both when only one of the conditions (cfg.group != defaultGroup or cfg.user != defaultUser) are satisfied

Yes, so they work as intended. If you change the default you'll have to create it yourself, and only the remaining setting with the default value is created.
