From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 9.6.0 -> 9.7.1
Date: Thu, 28 Mar 2024 19:10:29 +0000
Message-ID: <299800.rc1543505617@nixpkgs.nixlore.dev>
In-Reply-To: <299800.patch.e7a78e95d400@nixpkgs.nixlore.dev>
References: <299800@nixpkgs.nixlore.dev> <299800.patch.e7a78e95d400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299800#discussion_r1543505617
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -41,15 +40,25 @@ stdenv.mkDerivation rec {
> [...]
> -    cd dev
> -    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_pea.lpi && [ -f pea ]
> -    lazbuild --lazarusdir=${lazarus}/share/lazarus --widgetset=qt5 --build-all project_peach.lpi && [ -f peazip ]
> -    cd ..
> +
> +    lazbuild --add-package packages/metadarkstyle-main/metadarkstyle.lpk
> +
> +    cd peazip-sources/dev

```suggestion
    pushd peazip-sources/dev
```
