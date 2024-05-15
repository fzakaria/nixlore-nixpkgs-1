From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Wed, 15 May 2024 13:01:18 +0000
Message-ID: <311669.rc1601603363@nixpkgs.nixlore.dev>
In-Reply-To: <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1601603363
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunderbird.nix b/nixos/modules/programs/thunderbird.nix
> @@ -0,0 +1,97 @@
> [...]
> +  config,
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.programs.thunderbird;
> +  policyFormat = pkgs.formats.json { };
> +  thunderbirdVersion = "115";

The issue is that the documentation for the policies do not match the Thunderbird version 1:1. [Here](https://github.com/thunderbird/policy-templates/tree/master/templates/) they have a folder for esr102 esr115 est68 esr78 esr91 and central (the most up to date one).

I could just set the link to point to the most [recent documentation](https://github.com/thunderbird/policy-templates/tree/master/templates/central) at a higher risk that documentation and software versions diverge
