From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: fix binaries not being able to find libstdc++
Date: Mon, 22 Jul 2024 21:38:52 +0000
Message-ID: <329033.rc1687169037@nixpkgs.nixlore.dev>
In-Reply-To: <329033.rc1686399922@nixpkgs.nixlore.dev>
References: <329033@nixpkgs.nixlore.dev> <329033.rc1686399922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329033#discussion_r1687169037
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -32,6 +32,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>        runHook preInstall
>  
> +      # If we don’t turn this off, then you won’t be able to run binaries that
> +      # are installed by vcpkg.
> +      find -name '*linux*.cmake' -exec bash -c 'echo "set(VCPKG_FIXUP_ELF_RPATH OFF)" >> "$1"' -- {} \;

Oops. It was supposed to only search for files in the `triplets` directory. I just pushed a new version that fixes this issue.
