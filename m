From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 08:43:40 +0000
Message-ID: <418925.rc2160267218@nixpkgs.nixlore.dev>
In-Reply-To: <418925.rc2160264287@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.rc2160264287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160267218
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -36,6 +37,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-FM/6TtNhDml1V9C5VisjLcZ3CzXsuwCZrsoz4yP3kI8=";
>    };
>  
> +  patches = [
> +    # Enable using the forked pyliblo3 over the unmaintained pyliblo
> +    (fetchpatch2 {
> +      name = "prefer-pyliblo3-over-pyliblo.patch";
> +      url = "https://github.com/falkTX/Carla/pull/1933.patch";

Ah yes, PR urls are unstable and liable to be garbage collected, would this url be better `https://github.com/falkTX/Carla/pull/1933/commits/a81a2a545d2529233a6e0faa776fbd2d851442fb`? Or is there a different url which is stable?
