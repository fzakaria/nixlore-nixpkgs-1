From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor: add NSS library path to fix certificate manager
Date: Tue, 09 Jul 2024 12:37:56 +0000
Message-ID: <312664.rc1670455883@nixpkgs.nixlore.dev>
In-Reply-To: <312664.patch.69ee2ad2892d@nixpkgs.nixlore.dev>
References: <312664@nixpkgs.nixlore.dev> <312664.patch.69ee2ad2892d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312664#discussion_r1670455883
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
> @@ -31,6 +31,10 @@ stdenv.mkDerivation rec {
>      pkcs11helper
>    ];
>  
> +  qtWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ nss ]}"

We have `autoPatchelfHook` btw, does it work if adding to `buildInputs`? If not, try `runtimeDependencies`? `LD_LIBRARY_PATH` seems not recommended for some reasons
