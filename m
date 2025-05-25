From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 25 May 2025 20:27:32 +0000
Message-ID: <388463.rc2106299370@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2106299370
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

This isn't how you use `mkPackageOption`. This is probably what's causing the CI failure:

> Cacheable portion of option doc build failed.
> Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

```suggestion
        (if versionAtLeast config.system.stateVersion "25.11" then "dovecot" else "dovecot_2_3")
```
