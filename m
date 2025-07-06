From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/dovecot: improve and harden systemd unit"
Date: Sun, 06 Jul 2025 16:36:13 +0000
Message-ID: <422829.rc2188457896@nixpkgs.nixlore.dev>
In-Reply-To: <422829.rc2188079839@nixpkgs.nixlore.dev>
References: <422829@nixpkgs.nixlore.dev> <422829.rc2188079839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422829#discussion_r2188457896
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -692,23 +692,69 @@ in
>  
>      environment.etc."dovecot/dovecot.conf".source = cfg.configFile;
>  
> -    systemd.services.dovecot2 = {
> +    systemd.services.dovecot = {

This is the reason why I originally suggested 


```suggestion
    systemd.services.dovecot2 = {
      name = "dovecot";
```

btw; however ideally of course the attr and service name match up.

> Now I Just need to find a clean way in nixos-mailserver to understand whether dovecot or dovecot2 is the unit name used.

Add an internal option services.dovecot2.serviceNameIsDovecot, set it to true here and check whether it exists and is true in nixos-mailserver? Kinda awful but works (:
