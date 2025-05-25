From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 25 May 2025 21:02:42 +0000
Message-ID: <388463.rc2106306591@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2106299370@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2106299370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2106306591
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -288,6 +395,26 @@ in
>    options.services.dovecot2 = {
>      enable = mkEnableOption "the dovecot 2.x POP3/IMAP server";
>  
> +    package = mkPackageOption pkgs "dovecot" {
> +      default = [
> +        (if versionAtLeast config.system.stateVersion "25.11" then pkgs.dovecot else pkgs.dovecot_2_3)



> fwiw seems like CI didn't like `mkPackageOption` with `defaultText` either,

Correct, `mkPackageOption` doesn't take a `defaultText`; `mkPackageOption` exists to write a `defaultText` _for_ you, based on the supplied pkgs attr-path. See https://noogle.dev/f/lib/mkPackageOption

The suggestion to use `defaultText` was if manually calling `mkOption`, but it's only relevant if the docs don't like evaluating `if versionAtLeast config.system.stateVersion "25.11"`
