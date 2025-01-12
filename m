From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Sun, 12 Jan 2025 19:21:18 +0000
Message-ID: <372184.rc1912519777@nixpkgs.nixlore.dev>
In-Reply-To: <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1912519777
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,87 @@
> [...]
>    '';
>  
> -  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [
> +    (lib.getLib stdenv.cc.cc)
> +    SDL2
> +    libuv
> +    lz4

Weren't these two only required on Linux?
