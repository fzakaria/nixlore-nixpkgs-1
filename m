From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: fixes #258793
Date: Tue, 28 Nov 2023 13:35:14 +0000
Message-ID: <267319.rc1407773600@nixpkgs.nixlore.dev>
In-Reply-To: <267319.rc1407499929@nixpkgs.nixlore.dev>
References: <267319@nixpkgs.nixlore.dev> <267319.rc1407499929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267319#discussion_r1407773600
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -349,10 +351,10 @@ in
> [...]
>          NoNewPrivileges = true;
>          PrivateDevices = true;
> -        PrivateMounts = true;
> +        PrivateMounts = mkDefault true;
>          PrivateNetwork = mkDefault false;
>          PrivateTmp = true;
> -        PrivateUsers = true;
> +        PrivateUsers = mkDefault true;

It makes for a more friendly user interface though. IMO the nixos modules should be considered opinionated defaults at best
