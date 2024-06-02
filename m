From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Sun, 02 Jun 2024 21:59:16 +0000
Message-ID: <307601.rc1623659462@nixpkgs.nixlore.dev>
In-Reply-To: <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev> <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601#discussion_r1623659462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,109 @@
> [...]
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      restartTriggers = [ cfg.configFile ];
> +      serviceConfig = {
> +        ExecStart = lib.concatStringsSep " " [
> +          (lib.getExe cfg.package)
> +          cfg.mode
> +          "--disable-update-check"

Can we patch the in the package directly? No matter how we use it, the update-checker is kinda useless on nixos.
