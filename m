From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 08:45:38 +0000
Message-ID: <418925.rc2160267631@nixpkgs.nixlore.dev>
In-Reply-To: <418925.rc2160264287@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.rc2160264287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160267631
X-GitHub-Login: Prince213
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

Just appending ?full_index=1 should be enough.

https://patch-diff.githubusercontent.com/raw/falkTX/Carla/pull/1933.patch?full_index=1
