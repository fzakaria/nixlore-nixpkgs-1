From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigil: wrap qt app properly and move to by-name
Date: Sun, 06 Apr 2025 08:28:50 +0000
Message-ID: <396355.rc2030080041@nixpkgs.nixlore.dev>
In-Reply-To: <396355.rc2030077870@nixpkgs.nixlore.dev>
References: <396355@nixpkgs.nixlore.dev> <396355.rc2030077870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396355#discussion_r2030080041
X-GitHub-Login: Prince213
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

$out/bin/sigil is a shell script, so it will not be wrapped automatically. [^1]

But this line just prevents a no-op, maybe it should be removed.  What do you think?

[^1]: https://nixos.org/manual/nixpkgs/unstable/#qt-runtime-dependencies
