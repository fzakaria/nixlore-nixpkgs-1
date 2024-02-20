From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Tue, 20 Feb 2024 19:30:26 +0000
Message-ID: <287399.rc1496380509@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1496360051@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1496360051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1496380509
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -1,13 +1,16 @@
> [...]
>    cfg = config.services.logiops;
>    format = pkgs.formats.libconfig { };
>  in {
>    options.services.logiops = {
>      enable = mkEnableOption
>        "logiops, an unofficial userspace driver for HID++ Logitech devices";
> +    package = mkPackageOption pkgs "logiops" {
> +      example = "logiops_0_2_3";

It seems like `mkPackageOption` takes a `string`, and not the custom output type of `literalExpression`(?) Relevant CI failure: https://github.com/NixOS/nixpkgs/actions/runs/7978867807/job/21784925411?pr=287399
