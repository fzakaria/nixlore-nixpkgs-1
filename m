From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bind: harden systemd service
Date: Fri, 18 Oct 2024 19:11:35 +0000
Message-ID: <349548.rc1806923458@nixpkgs.nixlore.dev>
In-Reply-To: <349548.patch.63cd2b8e03e7@nixpkgs.nixlore.dev>
References: <349548@nixpkgs.nixlore.dev> <349548.patch.63cd2b8e03e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349548#discussion_r1806923458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -249,29 +249,68 @@ in
> [...]
> +    };
>      systemd.services.bind = {
>        description = "BIND Domain Name Server";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>  
>        preStart = ''
> -        mkdir -m 0755 -p /etc/bind

Love those changes regardless if the hardening :+1:
