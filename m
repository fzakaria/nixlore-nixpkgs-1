From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Wed, 07 Feb 2024 05:28:04 +0000
Message-ID: <286685.rc1480915000@nixpkgs.nixlore.dev>
In-Reply-To: <286685.rc1480781896@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.rc1480781896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1480915000
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/photonvision.nix b/nixos/modules/services/video/photonvision.nix
> @@ -0,0 +1,70 @@
> [...]
> +  options = {
> +    services.photonvision = {
> +      enable = mkEnableOption (mdDoc "Enable PhotonVision");
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.photonvision;
> +        defaultText = literalExpression "pkgs.zerotierone";

Yeah, I got the CI error about not being able to refer to `pkgs` and just looked at a random module for how to fix it. Thanks for the catch.
