From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libnbd: init at 1.18.2
Date: Fri, 24 May 2024 11:40:19 +0000
Message-ID: <313358.rc1613334450@nixpkgs.nixlore.dev>
In-Reply-To: <313358.patch.1955d528b962@nixpkgs.nixlore.dev>
References: <313358@nixpkgs.nixlore.dev> <313358.patch.1955d528b962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313358#discussion_r1613334450
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -32,8 +34,24 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  configureFlags = []
> +    ++ lib.optionals withPython [ "--with-python-installdir=${placeholder "out"}/${python3.sitePackages}" ];
> +
>    installFlags = [ "bashcompdir=$(out)/share/bash-completion/completions" ];
>  
> +  postInstall = lib.optionalString withPython ''
> +    mkdir -p ${placeholder "out"}/${python3.sitePackages}/nbd-${version}.dist-info

Instead of a heredoc, use a substituteAll template and something like

```suggestion
    install -Dm644 -t ${placeholder "out"}/${python3.sitePackages}/nbd-${version}.dist-info/METADATA ${./libndb-metadata}
```
