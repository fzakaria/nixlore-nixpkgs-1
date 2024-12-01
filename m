From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sun, 01 Dec 2024 13:32:18 +0000
Message-ID: <353651.rc1864895274@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1864879112@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1864879112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1864895274
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,293 @@
> [...]
> +    # If we're configured to run under a different user or group, ensure
> +    # the other default exists.
> +    users =
> +      lib.mkIf
> +        (
> +          cfg.settings.global.unix_socket_path == null || cfg.group != "conduwuit" || cfg.user != "conduwuit"
> +        )
> +        {

Oops, yeah, that should have been a `!=`. Will fix when I'm home.
