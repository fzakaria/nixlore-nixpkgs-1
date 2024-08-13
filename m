From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: fix cross build
Date: Tue, 13 Aug 2024 15:34:08 +0000
Message-ID: <334339.rc1715515007@nixpkgs.nixlore.dev>
In-Reply-To: <334339.patch.b1d3ab18e56a@nixpkgs.nixlore.dev>
References: <334339@nixpkgs.nixlore.dev> <334339.patch.b1d3ab18e56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334339#discussion_r1715515007
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
> @@ -62,7 +63,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  configurePhase = let
> +    cpu =
> +         ({ "x86_64" = "x64";
> +            "i686" = "x86";
> +            "arm" = "arm";
> +            "aarch64" = "arm64";
> +          }.${stdenv.hostPlatform.parsed.cpu.name}
> +        or (throw "no entry for cpu: ${stdenv.hostPlatform.parsed.cpu.name}"));

I think we can remove the throw. There isn't much difference between "no entry for cpu x" and "attribute x missing". Or we can improve the message: "skia does not support architecture x"
