From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goldwarden: init, goldwarden: package GUI
Date: Sat, 09 Mar 2024 23:48:31 +0000
Message-ID: <293117.rc1518691313@nixpkgs.nixlore.dev>
In-Reply-To: <293117.rc1518686294@nixpkgs.nixlore.dev>
References: <293117@nixpkgs.nixlore.dev> <293117.rc1518686294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293117#discussion_r1518691313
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

It is also used in the GUI and sometimes the client also starts the daemon on it's own and when it then is missing, things break.
