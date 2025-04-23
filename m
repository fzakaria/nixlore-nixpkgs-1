From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Wed, 23 Apr 2025 02:26:13 +0000
Message-ID: <400799.rc2055150765@nixpkgs.nixlore.dev>
In-Reply-To: <400799.rc2054997101@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.rc2054997101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2055150765
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -84,10 +84,22 @@ let
>        })
>      ];
>  
> +    # A NOTE regarding the Numpy version relaxing: Both Numpy versions 1.x &
> +    # 2.x are supported. However upstream wants to always build with Numpy 2,
> +    # and with it to still be able to run with a Numpy 1 or 2. We insist to
> +    # perform this substitution even though python3.pkgs.numpy is of version 2
> +    # nowadays, because our ecosystem unforetunatly doesn't allow easily

Fixed typo in both comment blocks.
