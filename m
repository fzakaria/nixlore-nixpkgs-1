From: "Assistant" <Assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Mon, 02 Sep 2024 22:17:44 +0000
Message-ID: <338579.rc1741267890@nixpkgs.nixlore.dev>
In-Reply-To: <338579.rc1741261908@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.rc1741261908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741267890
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

I'm not entirely sure I understand what you mean with this, the two options allow for either using a string, or a file path, so they serve slightly different functions.
