From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/fzf: add package option, fix ordering, and other cleanup
Date: Wed, 10 Apr 2024 21:10:03 +0000
Message-ID: <303201.rc1560059525@nixpkgs.nixlore.dev>
In-Reply-To: <303201.patch.42f4c8e92d23@nixpkgs.nixlore.dev>
References: <303201@nixpkgs.nixlore.dev> <303201.patch.42f4c8e92d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303201#discussion_r1560059525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
> @@ -1,18 +1,22 @@
> [...]
> -with lib;
> -
>  let
> +  inherit (lib) maintainers;
> +  inherit (lib.meta) getExe;
> +  inherit (lib.modules) mkIf mkRemovedOptionModule;
> +  inherit (lib.options) mkEnableOption;
> +  inherit (lib.strings) optionalString;

Please take the functions from lib. Where they are exactly is an implementation detail and just complicates things here.

Also we would avoid maintaining this list of functions by just prefixing the functions with lib.
