From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goldwarden: init, goldwarden: package GUI
Date: Thu, 07 Mar 2024 22:51:29 +0000
Message-ID: <293117.rc1516941250@nixpkgs.nixlore.dev>
In-Reply-To: <293117.rc1515384854@nixpkgs.nixlore.dev>
References: <293117@nixpkgs.nixlore.dev> <293117.rc1515384854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293117#discussion_r1516941250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/goldwarden.nix b/nixos/modules/programs/goldwarden.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [
> +      # for cli and polkit action
> +      cfg.package
> +      # binary exec's into pinentry which should match the DE
> +      pkgs."pinentry-${config.programs.gnupg.agent.pinentryFlavor}"

Yes, this requires #133542
