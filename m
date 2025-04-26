From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: change the variable from FLAKE to NH_FLAKE
Date: Sat, 26 Apr 2025 23:31:54 +0000
Message-ID: <402161.rc2061827492@nixpkgs.nixlore.dev>
In-Reply-To: <402161.rc2061820375@nixpkgs.nixlore.dev>
References: <402161@nixpkgs.nixlore.dev> <402161.rc2061820375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402161#discussion_r2061827492
X-GitHub-Login: arthsmn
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

Home-manager can work with different nixpkgs versions, but the unstable branch already has the latest version, so people using this change should have a newer nh. Idk how this can be the case, but I don't think it's worth it anyways.
