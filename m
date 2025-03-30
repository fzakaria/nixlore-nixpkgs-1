From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/e-imzo: initialize module
Date: Sun, 30 Mar 2025 13:05:28 +0000
Message-ID: <393835.rc2020152085@nixpkgs.nixlore.dev>
In-Reply-To: <393835.patch.20396156cb81@nixpkgs.nixlore.dev>
References: <393835@nixpkgs.nixlore.dev> <393835.patch.20396156cb81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393835#discussion_r2020152085
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -0,0 +1,39 @@
> [...]
> +  options = with lib; {
> +    services.e-imzo = {
> +      enable = mkEnableOption "E-IMZO";
> +
> +      package = mkPackageOption pkgs "e-imzo" {
> +        example = "unstable.e-imzo";
> +        extraDescription =
> +          "Feel free to use either unstable or your own custom e-imzo with this module.";

`unstable.e-imzo` is not an attribute in nixpkgs. Users with split stable/unstable setup usually already know how to refer to each channel. Or am I misunderstanding the option description?
