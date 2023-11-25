From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: fix cross-compilation from darwin
Date: Sat, 25 Nov 2023 10:58:45 +0000
Message-ID: <269724.rc1404845887@nixpkgs.nixlore.dev>
In-Reply-To: <269724.rc1404841775@nixpkgs.nixlore.dev>
References: <269724@nixpkgs.nixlore.dev> <269724.rc1404841775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269724#discussion_r1404845887
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
> @@ -26,6 +26,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # Case-insensitivity workaround for https://github.com/linux-pam/linux-pam/issues/569
> +  prePatch = lib.optionalString stdenv.buildPlatform.isDarwin ''
> +    rm CHANGELOG
> +    touch ChangeLog
> +  '';

Thanks! I assumed it would be fine since `linux-pam` is only supposed to be used on Linux. But `ofborg` has been struggling for some reason.
