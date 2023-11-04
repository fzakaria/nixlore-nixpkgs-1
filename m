From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: fix `security.sudo.package`
Date: Sat, 04 Nov 2023 16:56:40 +0000
Message-ID: <263475.rc1382429338@nixpkgs.nixlore.dev>
In-Reply-To: <263475.rc1379392624@nixpkgs.nixlore.dev>
References: <263475@nixpkgs.nixlore.dev> <263475.rc1379392624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263475#discussion_r1382429338
X-GitHub-Login: nicoonoclaste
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

`sudo` also provides a bunch of non-suid executables: `cvtsudoers`, `visudo`, `sudo_{logsrvd, sendlog}` and `sudoreplay`
