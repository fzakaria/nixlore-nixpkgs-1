From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Only setup nix-related tmpfiles if nix is enabled
Date: Sat, 05 Oct 2024 12:51:31 +0000
Message-ID: <343784.rc1788584603@nixpkgs.nixlore.dev>
In-Reply-To: <343784.patch.c39781c558ba@nixpkgs.nixlore.dev>
References: <343784@nixpkgs.nixlore.dev> <343784.patch.c39781c558ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343784#discussion_r1788584603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -233,10 +233,11 @@ in
>      system.activationScripts.stdio = ""; # obsolete
>      system.activationScripts.var = ""; # obsolete
>  
> -    systemd.tmpfiles.rules = [
> +    systemd.tmpfiles.rules = lib.optionals config.nix.enable [

We should swap the none conditional files to be in the front
