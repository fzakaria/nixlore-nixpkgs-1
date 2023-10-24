From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 21:55:07 +0000
Message-ID: <263203.rc1370856030@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.1b2b1364dee8@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.1b2b1364dee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370856030
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -239,11 +239,9 @@ in
> [...]
>  
> -    system.activationScripts.upsSetup = stringAfter [ "users" "groups" ]
> -      ''
> -        # Used to store pid files of drivers.
> -        mkdir -p /var/state/ups
> -      '';
> +    systemd.tmpfiles.rules = [
> +      "d /var/state/up -"

should be `/var/state/ups`
