From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rygel: make gtk support optional
Date: Fri, 15 Nov 2024 12:49:38 +0000
Message-ID: <355937.rc1843713885@nixpkgs.nixlore.dev>
In-Reply-To: <355937.rc1843375378@nixpkgs.nixlore.dev>
References: <355937@nixpkgs.nixlore.dev> <355937.rc1843375378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355937#discussion_r1843713885
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
> @@ -67,13 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      libmediaart
>      sqlite
>      systemd
>      tinysparql
>      shared-mime-info
> -  ] ++ (with gst_all_1; [
> +  ]
> +  ++ lib.optional withGtk gtk3

Thanks, that really helps to know. Done!
