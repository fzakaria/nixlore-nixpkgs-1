From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Wed, 31 Jul 2024 09:00:08 +0000
Message-ID: <307683.rc1698158376@nixpkgs.nixlore.dev>
In-Reply-To: <307683.rc1695311535@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.rc1695311535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1698158376
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +let
> +  csh = runCommand "csh" { } ''
> +    mkdir -p $out/bin
> +    ln -s ${lib.getExe tcsh} $out/bin/csh
> +  '';
> +in
> +stdenv.mkDerivation (self: {

Yeah I do want to keep it clean. Thanks for being so attentive! I think `finalAttrs` is more idiomatic for nix, I just forgot about it.
