From: "Assistant" <Assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Tue, 03 Sep 2024 01:14:33 +0000
Message-ID: <338579.rc1741324328@nixpkgs.nixlore.dev>
In-Reply-To: <338579.rc1741261908@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.rc1741261908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741324328
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -7,18 +7,37 @@ let
> [...]
>    cmdArgs =
>      [ "--port" cfg.port ]
> +    ++ optionals (cfg.isolateRooms) [ "--isolate-rooms" ]
> +    ++ optionals (!cfg.ready) [ "--disable-ready" ]
> +    ++ optionals (!cfg.chat) [ "--disable-chat" ]
>      ++ optionals (cfg.salt != null) [ "--salt" cfg.salt ]
> +    ++ optionals (cfg.motd != null) [ "--motd-file" "${pkgs.writeText "motd" cfg.motd}" ]
> +    ++ optionals (cfg.motdFile != null) [ "--motd-file" cfg.motdFile ]

I think I understand now, thanks.
I had to use `if then else` instead of `lib.mkIf` since the latter resolves to a set instead of a `string | null`, but I've set both of the `*File` instances to default to their raw option if set.
