From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Wed, 06 Dec 2023 16:45:25 +0000
Message-ID: <270611.rc1417651648@nixpkgs.nixlore.dev>
In-Reply-To: <270611@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#discussion_r1417651648
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -62,7 +62,7 @@ let
>            modules =
>              [ ../modules/installer/netboot/netboot.nix
>                ../modules/testing/test-instrumentation.nix
> -              { key = "serial"; }
> +              { key = "serial"; boot.initrd.systemd.enable = true; }

Could we continue testing with the scripted stage-1 (additionally)? I love that we're enabling use of systemd stage-1, but I'd not like if the scripted stage-1 bitrotted before being removed :)
