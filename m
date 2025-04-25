From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Fri, 25 Apr 2025 07:23:24 +0000
Message-ID: <401554.rc2059702468@nixpkgs.nixlore.dev>
In-Reply-To: <401554.rc2059518856@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev> <401554.rc2059518856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#discussion_r2059702468
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -31,7 +31,7 @@
>    libXrandr,
>    x11Support ? true,
>    waylandSupport ? true,
> -  nvidiaSupport ? true,
> +  nvidiaSupport ? stdenv.hostPlatform == stdenv.buildPlatform,

It also makes little sense. It was `true` before, as in, supported on all platforms. Blocking it on some platforms (but allowing it for some cross) is not the way, if cross is what breaks it.
