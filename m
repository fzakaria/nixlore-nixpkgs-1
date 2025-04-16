From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 16 Apr 2025 14:34:24 +0000
Message-ID: <398667.rc2047079315@nixpkgs.nixlore.dev>
In-Reply-To: <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2047079315
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,108 @@
> [...]
> +{
> +  options.services.headplane = {
> +    enable = mkEnableOption "headplane";
> +    package = mkPackageOption pkgs "headplane" { };
> +
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;

The current configuration file doesn't seem too long. It would be nice to leverage the type system to help prevent users shooting themselves in the foot instead of a "free form" type.
