From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: Support 32-bit portability
Date: Fri, 25 Apr 2025 08:44:49 +0000
Message-ID: <326948.rc2059825508@nixpkgs.nixlore.dev>
In-Reply-To: <326948.rc2059824769@nixpkgs.nixlore.dev>
References: <326948@nixpkgs.nixlore.dev> <326948.rc2059824769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326948#discussion_r2059825508
X-GitHub-Login: Mic92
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

I believe this is `mkAliasOptionModuleMD`. Same for the other options.
