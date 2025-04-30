From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtabmap: 0.21.4.1 -> 0.21.13
Date: Wed, 30 Apr 2025 15:46:27 +0000
Message-ID: <403078.rc2068961852@nixpkgs.nixlore.dev>
In-Reply-To: <403078.patch.d15fa5145d75@nixpkgs.nixlore.dev>
References: <403078@nixpkgs.nixlore.dev> <403078.patch.d15fa5145d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403078#discussion_r2068961852
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
> @@ -76,8 +69,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    #      # Fix C++20 template issues
> +    #      sed -i 's/~UThreadC<void>()/~UThreadC()/g' utilite/include/rtabmap/utilite/Posix/UThreadC.h
> +    #      sed -i 's/UThreadC<void>()/UThreadC()/g' utilite/include/rtabmap/utilite/Posix/UThreadC.h
> +    #    '';
> +    #  in [
> +    [
> +      "-Wno-dev"
> +      "-DVTK_QT_VERSION=5"

```suggestion
      (lib.cmakeFeature "VTK_QT_VERSION" "5")
```
