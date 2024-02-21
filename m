From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: wrap with x11 libraries
Date: Wed, 21 Feb 2024 11:41:35 +0000
Message-ID: <290409.rc1497377375@nixpkgs.nixlore.dev>
In-Reply-To: <290409.patch.a2b25216032f@nixpkgs.nixlore.dev>
References: <290409@nixpkgs.nixlore.dev> <290409.patch.a2b25216032f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290409#discussion_r1497377375
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
> @@ -30,6 +32,11 @@ rustPlatform.buildRustPackage rec {
>    nativeBuildInputs = [ cmake pkgconf ];
>    buildInputs = [ freetype expat ];
>  
> +  libs = with xorg; pkgs.lib.makeLibraryPath [libX11 libXcursor libXrandr libXi];
> +  postInstall = ''
> +    wrapProgram $out/bin/onagre --prefix LD_LIBRARY_PATH : $libs --prefix PATH : ${pop-launcher}/bin
> +  '';
> +

**Never** use `pkgs.`.

```suggestion
  postInstall = ''
    wrapProgram $out/bin/onagre \
      --prefix LD_LIBRARY_PATH ":" ${lib.makeLibraryPath [ libX11 libXcursor libXi libXrandr ];} \
      --prefix PATH ":" ${lib.getExe pop-launcher}
  '';

```
