From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 9.6.0 -> 9.7.1
Date: Fri, 29 Mar 2024 23:03:05 +0000
Message-ID: <299800.rc1544938097@nixpkgs.nixlore.dev>
In-Reply-To: <299800.rc1543503745@nixpkgs.nixlore.dev>
References: <299800@nixpkgs.nixlore.dev> <299800.rc1543503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299800#discussion_r1544938097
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

it just checks if those files exist and exits with 1 if they don't. before it would only check if the previous command ran successfully but doesn't doesn't make sense. not sure if it makes sense to leave it in since the installPhase will fail anyway if those files don't exist.
