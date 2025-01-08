From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Wed, 08 Jan 2025 18:19:01 +0000
Message-ID: <372184.rc1907607658@nixpkgs.nixlore.dev>
In-Reply-To: <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1907607658
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,38 +2,31 @@
> [...]
> +  buildInputs = [ (lib.getLib stdenv.cc.cc) SDL2 ];
>  
> -  # from lib/node_modules/igir/node_modules/@node-rs/crc32-linux-x64-musl/crc32.linux-x64-musl.node
> -  # Irrelevant to our use
> -  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
> +  dontPatchELF = true;
>  
>    meta = with lib; {

Thanks for updating this. Can you also remove `with lib;` while you're at it?

```suggestion
  meta = {
```
