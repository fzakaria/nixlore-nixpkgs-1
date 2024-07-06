From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-hookshot: init module
Date: Sat, 06 Jul 2024 20:14:22 +0000
Message-ID: <323196.rc1667431761@nixpkgs.nixlore.dev>
In-Reply-To: <323196.rc1663203739@nixpkgs.nixlore.dev>
References: <323196@nixpkgs.nixlore.dev> <323196.rc1663203739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323196#discussion_r1667431761
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/hookshot.nix b/nixos/modules/services/matrix/hookshot.nix
> @@ -0,0 +1,94 @@
> [...]
> +in {
> +  options = {
> +    services.matrix-hookshot = {
> +      enable = mkEnableOption "A bridge between Matrix and multiple project management services";
> +
> +      package = mkPackageOption pkgs "matrix-hookshot" {};
> +
> +      registrationFile = mkOption {type = types.path;};

I added a description, but a default value would not make sense to me as it's required to be defined by the user.
It also contains tokens for homeserver<->hookshot communication.
I think there may be cases where it wouldn't be wise to add them to the Nix store.

https://matrix.org/docs/older/application-services/
