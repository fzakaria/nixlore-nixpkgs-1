From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Wed, 14 Aug 2024 08:10:52 +0000
Message-ID: <334482.rc1716490302@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1716490302
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,304 @@
> [...]
> +      };
> +
> +      users.groups = optionalAttrs (cfg.group == "pr-tracker") { pr-tracker = { }; };
> +
> +      networking.firewall = mkIf cfg.openFirewall { allowedTCPPorts = [ 3000 ]; };
> +
> +      systemd.sockets.pr-tracker = {
> +        listenStreams = [ "0.0.0.0:3000" ];

This isn't configurable?
