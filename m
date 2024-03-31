From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ut1999: add x86_64-darwin, aarch64-linux, i686-linux support, innoextract: enable on darwin
Date: Sun, 31 Mar 2024 05:53:23 +0000
Message-ID: <300203.rc1545554206@nixpkgs.nixlore.dev>
In-Reply-To: <300203.patch.9c9dc1f366ee@nixpkgs.nixlore.dev>
References: <300203@nixpkgs.nixlore.dev> <300203.patch.9c9dc1f366ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300203#discussion_r1545554206
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -94,6 +99,11 @@ in stdenv.mkDerivation rec {
>        runHook postInstall
>      '';
>  
> +  # .so files in the SystemARM64 directory are not loaded properly on aarch64-linux
> +  appendRunpaths = lib.optional (stdenv.hostPlatform.system == "aarch64-linux") [
> +    "${placeholder "out"}/SystemARM64"

Also perhaps you may want to generalise this a bit, by defining `systemDir` in a broader scope, and use `${systemDir}` here.
