From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/e-imzo: initialize module
Date: Sun, 30 Mar 2025 17:20:53 +0000
Message-ID: <393835.rc2020204733@nixpkgs.nixlore.dev>
In-Reply-To: <393835.rc2020152085@nixpkgs.nixlore.dev>
References: <393835@nixpkgs.nixlore.dev> <393835.rc2020152085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393835#discussion_r2020204733
X-GitHub-Login: orzklv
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

I wanted to hint users to use custom version or package their own e-imzo in case the official mirror (e-imzo.soliq.uz) deletes old versions which they do as soon as they release new version. The old version 4.64 got removed real quick after jumping straight to 4.71 which resulted many users to fail in building the package.
