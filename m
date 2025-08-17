From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add service config for hayabusa
Date: Sun, 17 Aug 2025 00:12:46 +0000
Message-ID: <381971.rc2280654280@nixpkgs.nixlore.dev>
In-Reply-To: <381971.patch.e2135c8a9cad@nixpkgs.nixlore.dev>
References: <381971@nixpkgs.nixlore.dev> <381971.patch.e2135c8a9cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381971#discussion_r2280654280
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hayabusa.nix b/nixos/modules/services/misc/hayabusa.nix
> @@ -0,0 +1,50 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

We want to avoid using top-level `with lib;` expression, because it has many known drawback (including increasing eval times!).

- see: #208242
