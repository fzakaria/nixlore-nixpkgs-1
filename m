From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangojuice: use vkbasalt
Date: Wed, 05 Mar 2025 14:11:17 +0000
Message-ID: <387287.rc1981484100@nixpkgs.nixlore.dev>
In-Reply-To: <387287.patch.f23fccab4f6d@nixpkgs.nixlore.dev>
References: <387287@nixpkgs.nixlore.dev> <387287.patch.f23fccab4f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387287#discussion_r1981484100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
> @@ -32,6 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-NpNsYwktcce9R1LpoIL2vh5UzsgDqdPyS0D3mhM3F0w=";
>    };
>  
> +  patches = [ ./fix-vkbasalt-path.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace src/mangojuice.vala \
> +      --subst-var-by vkbasalt ${lib.getLib vkbasalt}/lib/vkbasalt/libvkbasalt.so

This can be done straight on the patch
