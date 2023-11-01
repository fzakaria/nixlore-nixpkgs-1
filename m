From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: fix `security.sudo.package`
Date: Wed, 01 Nov 2023 22:27:12 +0000
Message-ID: <263475.rc1379392624@nixpkgs.nixlore.dev>
In-Reply-To: <263475.patch.6e15779fda5c@nixpkgs.nixlore.dev>
References: <263475@nixpkgs.nixlore.dev> <263475.patch.6e15779fda5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263475#discussion_r1379392624
X-GitHub-Login: pbsds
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

Considering we have the SUID wrappers, is sudo in `systemPackages` needed at all?
