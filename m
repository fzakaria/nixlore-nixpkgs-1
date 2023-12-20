From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 13:26:18 +0000
Message-ID: <275281.rc1432713161@nixpkgs.nixlore.dev>
In-Reply-To: <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1432713161
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    systemd.services.mympd = {
> +      description = "MyMPD Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = with lib; ''
> +        config_dir="/var/lib/mympd/config"
> +        mkdir -p "$config_dir"

I think you should add a `tmpfiles` configuration for `/var/lib/mympd`. I was about to almost suggest to make the path to this option configurable, but I guess it is not possible if we insist upon using `StateDirectory` and `CacheDirectory` Systemd options... This is the conclusion I reached after reading this:

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=
