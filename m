From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/redlib: format, add maintainer, add cfg.settings, use upstream systemd unit
Date: Tue, 19 Nov 2024 19:52:46 +0000
Message-ID: <345715.rc1848977090@nixpkgs.nixlore.dev>
In-Reply-To: <345715.patch.4a0893c1866a@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev> <345715.patch.4a0893c1866a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715#discussion_r1848977090
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
> @@ -41,50 +67,51 @@ in
> [...]
> +      environment = mapAttrs (_: v: if isBool v then boolToString' v else toString v) cfg.settings;
> +      serviceConfig = {
> +        ExecStart = [
> +          ""
> +          "${lib.getExe cfg.package} ${args}"
> +        ];
> +        AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
> +        CapabilityBoundingSet = if (cfg.port < 1024) then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];

Minor nitpick: All of these `(cfg.port < 1024)` checks could be moved into one `lib.mkIf`. But that is not really important.
