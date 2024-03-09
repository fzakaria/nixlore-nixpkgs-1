From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goldwarden: init, goldwarden: package GUI
Date: Sat, 09 Mar 2024 23:36:51 +0000
Message-ID: <293117.rc1518686294@nixpkgs.nixlore.dev>
In-Reply-To: <293117.patch.7ffcd69c1ff9@nixpkgs.nixlore.dev>
References: <293117@nixpkgs.nixlore.dev> <293117.patch.7ffcd69c1ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293117#discussion_r1518686294
X-GitHub-Login: MinerSebas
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

Does this need to be in `environment.systemPackages`?
In my personal setup, adding a `path = [ pkgs."pinentry-${config.programs.gnupg.agent.pinentryFlavor}" ];` to the service also worked.
