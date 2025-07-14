From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 16:38:08 +0000
Message-ID: <424954.rc2205353045@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205353045
X-GitHub-Login: jfly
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

nit (this is a pet peeve of mine, feel free to disagree/ignore): I love using arrays for arguments if possible, but as written this feels like a footgun. What would happen in the future if somebody tries to add an argument that has a space in it? Won't it be incorrectly be interpreted as 2 arguments?

Does nixpkgs lib have some function that's the equivalent of python's [`shlex.join`](https://docs.python.org/3/library/shlex.html#shlex.join)?
