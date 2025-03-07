From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: fix build for FreeBSD
Date: Fri, 07 Mar 2025 11:39:53 +0000
Message-ID: <387712.rc1984919131@nixpkgs.nixlore.dev>
In-Reply-To: <387712.patch.b75c1897a029@nixpkgs.nixlore.dev>
References: <387712@nixpkgs.nixlore.dev> <387712.patch.b75c1897a029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387712#discussion_r1984919131
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -54,7 +57,10 @@
>    libcanberra,
>    xorg,
>    libmysofa,
> -  ffadoSupport ? x11Support && lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform,
> +  ffadoSupport ?
> +    x11Support
> +    && lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform
> +    && stdenv.hostPlatform.isLinux,

Same here
