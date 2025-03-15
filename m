From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 15 Mar 2025 22:03:32 +0000
Message-ID: <367695.rc1997349314@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1981389542@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1981389542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1997349314
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocsolver/default.nix b/pkgs/development/rocm-modules/6/rocsolver/default.nix
> @@ -36,12 +50,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    hash = "sha256-tglQpwCSFABRuEDiJrzQVFIdx9p85E2MiUYN0aoTAXo=";
> +    hash = "sha256-+sGU+0CB48iolJSyYo+xH36q5LCUp+nKtOYbguzMuhg=";
>    };
>  
>    nativeBuildInputs =
>      [
>        cmake
> +      # no ninja, it buffers console output and nix times out long periods of no output

TERM=dumb doesn't turn off buffering so a single very slow step that would have intermediate logs can still time out. Not sure if in practice it'll be a problem but I ran into it during testing.
