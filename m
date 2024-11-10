From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glances: init
Date: Sun, 10 Nov 2024 23:13:30 +0000
Message-ID: <303320.rc1835810485@nixpkgs.nixlore.dev>
In-Reply-To: <303320.rc1825343399@nixpkgs.nixlore.dev>
References: <303320@nixpkgs.nixlore.dev> <303320.rc1825343399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303320#discussion_r1835810485
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glances.nix b/nixos/modules/services/monitoring/glances.nix
> @@ -0,0 +1,79 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.services."glances" = {
> +      description = "Glances";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {

Using `DynamicUser` is not possible here?
