From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: fix cross for different bit depths between build and host
Date: Sat, 10 May 2025 08:39:57 +0000
Message-ID: <405818.rc2083042451@nixpkgs.nixlore.dev>
In-Reply-To: <405818.patch.66bd1333413f@nixpkgs.nixlore.dev>
References: <405818@nixpkgs.nixlore.dev> <405818.patch.66bd1333413f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405818#discussion_r2083042451
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -12,7 +12,9 @@
>      stdenv.hostPlatform == stdenv.buildPlatform && lib.meta.availableOn stdenv.hostPlatform perl,
>    perl,
>    withPython ?
> -    !stdenv.hostPlatform.isStatic && lib.meta.availableOn stdenv.hostPlatform python3Packages.python,
> +    !stdenv.hostPlatform.isStatic # static can't load python libraries
> +    && lib.meta.availableOn stdenv.hostPlatform python3Packages.python # no python if unavailable

This comment seems redundant.
