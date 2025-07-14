From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 22:27:07 +0000
Message-ID: <424954.rc2205929480@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205353045@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205353045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205929480
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -252,21 +254,56 @@ in
>        before = [ "postfix.service" ];
>        wantedBy = [ "multi-user.target" ];
>        requires = [ "postsrsd-generate-secrets.service" ];
> +      restartTriggers = [ configFile ];
>  
>        serviceConfig = {
> -        ExecStart = "${lib.getExe pkgs.postsrsd} -C ${configFile}";
> +        ExecStart = toString [

`utils.escapeSystemdExecArgs` is the most purpose-built function we have for this. Migrated to it.

Looking at the usage of `postsrsd` extra arguments are not a concern.
