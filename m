From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Mon, 24 Mar 2025 08:24:22 +0000
Message-ID: <338794.rc2009690901@nixpkgs.nixlore.dev>
In-Reply-To: <338794.rc1759784237@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.rc1759784237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r2009690901
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,273 @@
> [...]
> +    qmake -o Makefile DocFormatLib.pro
> +    make
> +    cd ../../../../..
> +
> +    cd core/MsBinaryFile/Projects/PPTFormatLib/Linux
> +    qmake -o Makefile PPTFormatLib.pro
> +    make
> +    cd ../../../../..

I've split each subproject to its own derivation. This way we can reduce the scope of customizations/patches and have a fine-grained tree of the dependencies between components, instead of building them serially, and allow building them in isolation.
