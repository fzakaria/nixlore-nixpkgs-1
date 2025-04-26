From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: Support 32-bit portability
Date: Sat, 26 Apr 2025 14:41:42 +0000
Message-ID: <326948.rc2061357157@nixpkgs.nixlore.dev>
In-Reply-To: <326948.rc2059824769@nixpkgs.nixlore.dev>
References: <326948@nixpkgs.nixlore.dev> <326948.rc2059824769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326948#discussion_r2061357157
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
> @@ -5,62 +5,146 @@
> [...]
> -  config = lib.mkIf config.programs.nix-ld.enable {
> -    environment.ldso = "${cfg.package}/libexec/nix-ld";
> +  imports =
> +    let
> +      system = pkgs.system or ''''${pkgs.system}'';
> +    in
> +    [
> +      (mkRenamedOptionModule

Thank you, this does resolve the issue about the deprecation warning, and I do agree it makes it more portable. Now the remaining question is about the defaults
