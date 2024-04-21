From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 9.6.0 -> 9.7.1
Date: Sun, 21 Apr 2024 19:03:03 +0000
Message-ID: <299800.rc1573887074@nixpkgs.nixlore.dev>
In-Reply-To: <299800.rc1543503745@nixpkgs.nixlore.dev>
References: <299800@nixpkgs.nixlore.dev> <299800.rc1543503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299800#discussion_r1573887074
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -41,15 +40,25 @@ stdenv.mkDerivation rec {
> [...]
> -    cd ..
> +
> +    lazbuild --add-package packages/metadarkstyle-main/metadarkstyle.lpk
> +
> +    cd peazip-sources/dev
> +
> +    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_pea.lpi
> +    [ -f pea ]

i don't remember why these tests were even added but i removed them because it'll fail in the installPhase anyway
