From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Mon, 02 Sep 2024 23:47:04 +0000
Message-ID: <338579.rc1741293765@nixpkgs.nixlore.dev>
In-Reply-To: <338579.rc1741261908@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.rc1741261908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741293765
X-GitHub-Login: emilazy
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

What I mean is that you can implement `cfg.motd` with e.g. `services.syncplay.motdFile = lib.mkIf (cfg.motd != null) (builtins.toFile "syncplay-motd" cfg.motd);` rather than handling them both separately. It’s pretty common to do that kind of thing in NixOS modules, although sadly my memory and ripgrep have both failed me at turning up many explicit examples :) (But there’s e.g. `nixos/modules/services/monitoring/longview.nix`.)

(It could also be done locally, with e.g. `motdFile = if cfg.motdFile != null then cfg.motdFile else …`, but that seems less elegant to me. It’s also possible that other people with more experience with these kinds of settings than me would have more refined opinions about what the best way is, but it seems good to me to at least avoid duplicating the handling of the command‐line option, and to raise an error if both options are set, which I believe the approach I suggested should achieve.)
