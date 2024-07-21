From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xrdp: allow to specify a listen string as port
Date: Sun, 21 Jul 2024 17:55:08 +0000
Message-ID: <315101.rc1685786158@nixpkgs.nixlore.dev>
In-Reply-To: <315101.patch.9009f925da94@nixpkgs.nixlore.dev>
References: <315101@nixpkgs.nixlore.dev> <315101.patch.9009f925da94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315101#discussion_r1685786158
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -59,10 +59,10 @@ in
>        };
>  
>        port = mkOption {
> -        type = types.port;
> -        default = 3389;
> +        type = types.enum [ types.port types.str ];

Sounds like this will not work with `openFirewall`. It will probably be better to add a new option and make it mutually incompatible with port.
