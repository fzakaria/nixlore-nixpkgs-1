From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cupsd: allow cups package override
Date: Sun, 17 Dec 2023 09:06:38 +0000
Message-ID: <274807.rc1429085917@nixpkgs.nixlore.dev>
In-Reply-To: <274807.patch.18d65382d686@nixpkgs.nixlore.dev>
References: <274807@nixpkgs.nixlore.dev> <274807.patch.18d65382d686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274807#discussion_r1429085917
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -140,6 +141,8 @@ in
>          '';
>        };
>  
> +      cups.package = lib.mkPackageOption pkgs "cups" {};

I find it a bit weird that this module's options are prefixed with `services.printing` rather than `services.cups`, which leads to this option having to be prefixed with `cups.` to make any sense. But that is a bit of a sidenote. Given the circumstances, this seems fine.
