From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: 4.46.3 -> 4.47.2
Date: Wed, 16 Apr 2025 15:40:20 +0000
Message-ID: <389926.rc2047214849@nixpkgs.nixlore.dev>
In-Reply-To: <389926.rc2041173465@nixpkgs.nixlore.dev>
References: <389926@nixpkgs.nixlore.dev> <389926.rc2041173465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389926#discussion_r2047214849
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
> @@ -2,28 +2,32 @@
> [...]
>    libsForQt5,
> +  qt6,
>  }:
>  
> +let
> +  rcc = runCommand "rcc" { } ''
> +    mkdir -p $out/bin
> +    cp ${lib.getExe' libsForQt5.qt5.qtbase.dev "rcc"} $out/bin

Checked their official Dockerfile, they also seem to use Qt5 rcc.
Maybe add a comment about it for future reference, otherwise LGTM
