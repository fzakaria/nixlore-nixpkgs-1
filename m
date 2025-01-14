From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Tue, 14 Jan 2025 13:51:16 +0000
Message-ID: <370232.rc1914848558@nixpkgs.nixlore.dev>
In-Reply-To: <370232.patch.d09b941d0d9c@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev> <370232.patch.d09b941d0d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#discussion_r1914848558
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -115,343 +120,343 @@ let
>      "build-system"
>    ];
>  
> -in
> -
> -{
> -  name ? "${attrs.pname}-${attrs.version}",
> +  genExtraAttrs =

This should probably no longer be "extra" attrs, since it's no longer an overlay.
