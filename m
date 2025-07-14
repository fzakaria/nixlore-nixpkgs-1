From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 13:56:38 +0000
Message-ID: <424954.rc2205015737@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205015737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -252,21 +254,56 @@ in
> [...]
>        wantedBy = [ "multi-user.target" ];
>        requires = [ "postsrsd-generate-secrets.service" ];
> +      restartTriggers = [ configFile ];
>  
>        serviceConfig = {
> -        ExecStart = "${lib.getExe pkgs.postsrsd} -C ${configFile}";
> +        ExecStart = toString [
> +          (lib.getExe pkgs.postsrsd)

Can we add a package option?
