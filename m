From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: autoPatchelf manually to avoid mangling cache
Date: Fri, 06 Dec 2024 23:49:08 +0000
Message-ID: <362412.rc1874146950@nixpkgs.nixlore.dev>
In-Reply-To: <362412.patch.d8d8b8d9867b@nixpkgs.nixlore.dev>
References: <362412@nixpkgs.nixlore.dev> <362412.patch.d8d8b8d9867b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362412#discussion_r1874146950
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
> @@ -85,11 +85,15 @@ stdenv.mkDerivation {
>    installPhase = ''
>      runHook preInstall
>      cp -r . $out
> +  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    autoPatchelf "$out/bin" "$out/lib" "$out/libexec"

Maybe add a comment explaining that we're specifically avoiding `$out/share`, where the precompiled files live?
