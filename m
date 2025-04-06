From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigil: wrap qt app properly and move to by-name
Date: Sun, 06 Apr 2025 08:52:03 +0000
Message-ID: <396355.rc2030085716@nixpkgs.nixlore.dev>
In-Reply-To: <396355.rc2030077870@nixpkgs.nixlore.dev>
References: <396355@nixpkgs.nixlore.dev> <396355.rc2030077870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396355#discussion_r2030085716
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sigil/package.nix b/pkgs/by-name/si/sigil/package.nix
> @@ -30,37 +26,50 @@ stdenv.mkDerivation rec {
> [...]
> +    mv bin/Sigil.app $out/Applications
> +    # https://github.com/NixOS/nixpkgs/issues/186653
> +    chmod -x $out/Applications/Sigil.app/Contents/lib/*.dylib
> +
> +    runHook postInstall
>    '';
>  
> +  dontWrapQtApps = stdenv.hostPlatform.isLinux;

Maybe documentation is outdated, but it properly wrapped for me automatically.
