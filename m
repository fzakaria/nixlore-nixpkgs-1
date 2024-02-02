From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/opsdroid: init
Date: Fri, 02 Feb 2024 08:14:54 +0000
Message-ID: <274848.rc1475709315@nixpkgs.nixlore.dev>
In-Reply-To: <274848.patch.1be521226e3c@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev> <274848.patch.1be521226e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848#discussion_r1475709315
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opsdroid.nix b/nixos/modules/services/networking/opsdroid.nix
> @@ -0,0 +1,56 @@
> [...]
> +  settingsFile = yaml.generate "opsdroid.yaml" cfg.settings;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.raitobezarius ];
> +  options.services.opsdroid = {
> +    enable = mkEnableOption "opsdroid, bot framework";
> +    package = mkPackageOptionMD pkgs "opsdroid" { };
> +    secretsFile = mkOption {

Just making sure - there's no usecase for this without secrets? Else, could we default this to `null`, to avoid forcing the user to set it?
