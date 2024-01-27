From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 27 Jan 2024 22:16:33 +0000
Message-ID: <274052.rc1468669821@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441185512@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441185512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1468669821
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +        ProtectHome = true;
> +        PrivateTmp = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        User = "draupnir";
> +        Restart = "on-failure";
> +
> +        /* TODO: wait for #102397 to be resolved. Then load secrets from $CREDENTIALS_DIRECTORY+"/NAME"

https://systemd.io/CREDENTIALS/

Basically, `LoadCredential=` makes systemd load a file from anywhere on the file system, and provide it for the service below `$CREDENTIALS_DIRECTORY`. That way the secret permissions can be even tighter, like for example chmod `0000`. All you have to do is reference `$CREDENTIALS_DIRECTORY/access_token` in the config file.
