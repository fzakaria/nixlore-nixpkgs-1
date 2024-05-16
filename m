From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Thu, 16 May 2024 04:31:23 +0000
Message-ID: <309064.rc1602590449@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1601631221@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1601631221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1602590449
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -1,35 +1,43 @@
> [...]
> +  stdenv,
> +  substituteAll,
> +  vulkan-loader,
> +  wayland,
>  }:
> -
> +let
> +  shaderc-patched = callPackage ./shaderc-patched.nix { };

As I said before, shaderc works like a vendored lib - but instead of pulling the whole code, they just distribute a patch.
For all the effects and purposes, it is a mid term between inserting the whole source code and installing a library.
