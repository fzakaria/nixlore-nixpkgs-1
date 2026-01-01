From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 01 Jan 2026 19:51:23 +0000
Message-ID: <388463.rc2656576533@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2637732912@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2637732912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2656576533
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -287,6 +397,25 @@ in
>    options.services.dovecot2 = {
>      enable = mkEnableOption "the dovecot 2.x POP3/IMAP server";
>  
> +    package = mkPackageOption pkgs "dovecot" { } // {
> +      default =
> +        if versionAtLeast config.system.stateVersion "25.11" then pkgs.dovecot else pkgs.dovecot_2_3;

I think @Jappie3  is aware of this, see his comment on the outstanding tasks above. @Jappie3 would be great to finalize this. :)
