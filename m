From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-hookshot: init module
Date: Tue, 02 Jul 2024 21:56:54 +0000
Message-ID: <323196.rc1663211588@nixpkgs.nixlore.dev>
In-Reply-To: <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
References: <323196@nixpkgs.nixlore.dev> <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323196#discussion_r1663211588
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/hookshot.nix b/nixos/modules/services/matrix/hookshot.nix
> @@ -0,0 +1,94 @@
> [...]
> +with lib; let
> +  cfg = config.services.matrix-hookshot;
> +  opt = options.services.matrix-hookshot;
> +  configFile = pkgs.writeText "matrix-hookshot-config.yml" (lib.generators.toYAML {} cfg.settings);
> +in {
> +  options = {
> +    services.matrix-hookshot = {
> +      enable = mkEnableOption "A bridge between Matrix and multiple project management services";

`mkEnableOption` is a bit weird, because it formats the doc as `Whether to enable ${x}.`. This would then become "Whether to enable A bridge between ...". You might want to at least lowercase the first letter, or potentially write "matrix-hookshot, a bridge ..."
