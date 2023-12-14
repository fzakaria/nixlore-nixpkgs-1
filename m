From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Backport 271078 to staging 23.11
Date: Thu, 14 Dec 2023 18:33:55 +0000
Message-ID: <273040.rc1427124185@nixpkgs.nixlore.dev>
In-Reply-To: <273040.rc1425924798@nixpkgs.nixlore.dev>
References: <273040@nixpkgs.nixlore.dev> <273040.rc1425924798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273040#discussion_r1427124185
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix b/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation {
>      cp -R * $out/include
>    '';
>  
> +  postFixup = ''
> +    mkdir -p $out/nix-support
> +    echo $pname >> "$out/nix-support/include-in-cudatoolkit-root"
> +  '';
> +

Yes, I should
