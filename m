From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:55:29 +0000
Message-ID: <367695.rc1981455889@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981455889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocdbgapi/default.nix b/pkgs/development/rocm-modules/6/rocdbgapi/default.nix
> @@ -83,21 +93,23 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace $out/lib/cmake/amd-dbgapi/amd-dbgapi-targets.cmake \
> -      --replace "/build/source/build" "$out"
> -  '' + lib.optionalString buildDocs ''
> -    mv $out/share/html/amd-dbgapi $doc/share/doc/amd-dbgapi/html
> -    rmdir $out/share/html
> -  '';
> +      substituteInPlace $out/lib/cmake/amd-dbgapi/amd-dbgapi-targets.cmake \
> +        --replace "/build/source/build" "$out"

Those should also use replace-fail
