From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-hookshot: init module
Date: Tue, 02 Jul 2024 21:52:37 +0000
Message-ID: <323196.rc1663208521@nixpkgs.nixlore.dev>
In-Reply-To: <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
References: <323196@nixpkgs.nixlore.dev> <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323196#discussion_r1663208521
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/hookshot.nix b/nixos/modules/services/matrix/hookshot.nix
> @@ -0,0 +1,94 @@
> [...]
> +      enable = mkEnableOption "A bridge between Matrix and multiple project management services";
> +
> +      package = mkPackageOption pkgs "matrix-hookshot" {};
> +
> +      registrationFile = mkOption {type = types.path;};
> +
> +      settings = mkOption {
> +        type = types.attrs;

You'll probably want to use `pkgs.formats.yaml` and a submodule with `freeformType` (see also use of `<format>.generate` instead of `lib.generators`). Have a look here for a module to reference: https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/web-apps/slskd.nix
