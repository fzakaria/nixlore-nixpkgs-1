From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: fix `security.sudo.package`
Date: Fri, 03 Nov 2023 10:22:00 +0000
Message-ID: <263475.rc1381446695@nixpkgs.nixlore.dev>
In-Reply-To: <263475.rc1379392624@nixpkgs.nixlore.dev>
References: <263475@nixpkgs.nixlore.dev> <263475.rc1379392624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263475#discussion_r1381446695
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -247,7 +245,7 @@ in
>        };
>      };
>  
> -    environment.systemPackages = [ sudo ];
> +    environment.systemPackages = [ cfg.package ];

At the very least for man-pages & localized messages, perhaps for sudoers.so et al., but that's enough reason already to not discuss it in this bugfix PR. If you'd like to investigate further, feel free :)
