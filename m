From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: init module
Date: Fri, 26 Jul 2024 22:11:11 +0000
Message-ID: <330046.rc1693644910@nixpkgs.nixlore.dev>
In-Reply-To: <330046.rc1693013716@nixpkgs.nixlore.dev>
References: <330046@nixpkgs.nixlore.dev> <330046.rc1693013716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330046#discussion_r1693644910
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,104 @@
> [...]
> +{
> +  options.services.stirling-pdf = {
> +    enable = lib.mkEnableOption "the stirling-pdf service";
> +
> +    package = lib.mkPackageOption pkgs "stirling-pdf" { };
> +
> +    environment = lib.mkOption {
> +      type = lib.types.attrsOf (lib.types.nullOr (lib.types.either lib.types.str lib.types.path));

Yeah that's a good idea.
