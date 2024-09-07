From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] otel-desktop-viewer: fix build on darwin
Date: Sat, 07 Sep 2024 08:32:37 +0000
Message-ID: <336636.rc1748008072@nixpkgs.nixlore.dev>
In-Reply-To: <336636.patch.0bd47b9d1733@nixpkgs.nixlore.dev>
References: <336636@nixpkgs.nixlore.dev> <336636.patch.0bd47b9d1733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336636#discussion_r1748008072
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
> @@ -17,11 +18,13 @@ buildGoModule rec {
>    };
>  
>    # https://github.com/CtrlSpice/otel-desktop-viewer/issues/139
> -  patches = [ ./version-0.1.4.patch ];
> +  # https://github.com/NixOS/nixpkgs/issues/301925
> +  patches = [ ./version-0.1.4.patch ]
> +    ++ lib.optional (stdenv.system == "aarch64-darwin") ./go-m1cpu-0.1.6.patch;

The patch inclusion should not be conditional, or we'll have two hashes
