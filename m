From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Wed, 01 Jan 2025 01:37:31 +0000
Message-ID: <369729.rc1900305533@nixpkgs.nixlore.dev>
In-Reply-To: <369729.patch.aa1203429f56@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev> <369729.patch.aa1203429f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#discussion_r1900305533
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -15,6 +16,8 @@ bambu-studio.overrideAttrs (
>        hash = "sha256-h+cHWhrp894KEbb3ic2N4fNTn13WlOSYoMsaof0RvRI=";
>      };
>  
> +    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ gcc13 ];

I'm not sure what the implications of this are. I think it might be cleaner to just override the stdenv with `gcc13Stdenv`.
