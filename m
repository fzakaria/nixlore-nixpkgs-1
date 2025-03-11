From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensubdiv: Get building for windows
Date: Tue, 11 Mar 2025 01:50:29 +0000
Message-ID: <290096.rc1988240964@nixpkgs.nixlore.dev>
In-Reply-To: <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
References: <290096@nixpkgs.nixlore.dev> <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290096#discussion_r1988240964
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
> @@ -109,15 +110,21 @@ stdenv.mkDerivation rec {
> [...]
> 
> -  postInstall = ''
> -    moveToOutput "lib/*.a" $static
> -  '';
> +  postInstall =
> +    if stdenv.hostPlatform.isWindows then
> +      ''
> +        ln -s $out $static

Since it was mentioned in PR desc…I don’t know of a better way to do this. Except perhaps to have different outputs on Windows…not sure if that is reasonable.
