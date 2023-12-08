From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.3.3 -> 0.4.1
Date: Fri, 08 Dec 2023 14:22:05 +0000
Message-ID: <272899.rc1420535727@nixpkgs.nixlore.dev>
In-Reply-To: <272899.rc1420529461@nixpkgs.nixlore.dev>
References: <272899@nixpkgs.nixlore.dev> <272899.rc1420529461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272899#discussion_r1420535727
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mission-center/default.nix b/pkgs/applications/misc/mission-center/default.nix
> @@ -104,14 +106,14 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace src/main.rs \
> +    substituteInPlace $cargoDepsCopy/gl_loader-*/src/glad.c \
>        --replace "libGL.so.1" "${libGL}/lib/libGL.so.1"

I can't find any difference after adding the vulkan lib though. Except that it doesn't complain about that anymore.
