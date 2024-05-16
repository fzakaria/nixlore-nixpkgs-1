From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: fix build
Date: Thu, 16 May 2024 11:08:01 +0000
Message-ID: <312020.rc1603142617@nixpkgs.nixlore.dev>
In-Reply-To: <312020.patch.74e18ebb6285@nixpkgs.nixlore.dev>
References: <312020@nixpkgs.nixlore.dev> <312020.patch.74e18ebb6285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312020#discussion_r1603142617
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -25,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
>      cp $src $out/share/java/ATLauncher.jar
>  
>      makeWrapper ${jre}/bin/java $out/bin/atlauncher \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ xorg.libXxf86vm udev ]}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd udev xorg.libXxf86vm ]}" \

```suggestion
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
```
