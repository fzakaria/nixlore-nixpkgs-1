From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tika: init module
Date: Fri, 12 Jul 2024 12:36:20 +0000
Message-ID: <326532.rc1675783682@nixpkgs.nixlore.dev>
In-Reply-To: <326532.rc1675776533@nixpkgs.nixlore.dev>
References: <326532@nixpkgs.nixlore.dev> <326532.rc1675776533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326532#discussion_r1675783682
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/tika.nix b/nixos/modules/services/search/tika.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +
> +        ExecStart = "${getExe' cfg.package "tika-server"} --host ${cfg.listenAddress} --port ${toString cfg.port}";

Fixed. Note: Tika ships 2 binaries, `tika-server` is set as default. If by any chance, that is modified, the service will be broken now.
