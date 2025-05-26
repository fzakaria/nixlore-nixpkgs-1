From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 26 May 2025 20:25:20 +0000
Message-ID: <388463.rc2107826689@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2106299370@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2106299370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2107826689
X-GitHub-Login: Jappie3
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

just tested it, seems like the doc builder throws on `default` when I filter on version, so I'll leave `defaultText` in for those 3 options

```
while evaluating attribute '"services.dovecot2.mailLocation"'

[...]

while calling 'majorMinor'

[...]

error: attribute 'services' missing
at /nix/store/b5sys3nc3sanmqmx68yhvn2nxx6q4snq-nixos/modules/services/mail/dovecot.nix:39:9:
    38|
    39|   cfg = config.services.dovecot2;
      |         ^
    40|   dovecotPkg = pkgs.dovecot;
```
