From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: split between server roles and make them activatable separately
Date: Fri, 14 Feb 2025 15:56:12 +0000
Message-ID: <337364.rc1956372952@nixpkgs.nixlore.dev>
In-Reply-To: <337364.rc1955334685@nixpkgs.nixlore.dev>
References: <337364@nixpkgs.nixlore.dev> <337364.rc1955334685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337364#discussion_r1956372952
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/heimdal.nix b/nixos/modules/services/system/kerberos/heimdal.nix
> @@ -66,7 +66,7 @@ in
>          };
>        });
>  
> -    systemd.services.kadmind = {
> +    systemd.services.kadmind = lib.mkIf cfg.roles.administrationServer {

Actually I really like your way!
