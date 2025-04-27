From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: change the variable from FLAKE to NH_FLAKE
Date: Sun, 27 Apr 2025 12:12:06 +0000
Message-ID: <402161.rc2062611457@nixpkgs.nixlore.dev>
In-Reply-To: <402161.rc2061820375@nixpkgs.nixlore.dev>
References: <402161@nixpkgs.nixlore.dev> <402161.rc2061820375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402161#discussion_r2062611457
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -77,7 +77,7 @@ in
>      environment = lib.mkIf cfg.enable {
>        systemPackages = [ cfg.package ];
>        variables = lib.mkIf (cfg.flake != null) {
> -        FLAKE = cfg.flake;
> +        NH_FLAKE = cfg.flake;

In general, HM will make a scene if the nixpkgs/nixos version is on a different branch: https://github.com/nix-community/home-manager/blob/2f5819a962489e037a57835f63ed6ff8dbc2d5fb/modules/home-environment.nix#L539

So some guardrails will not hurt here but I severely doubt this will ever be a problem to someone.
