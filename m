From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: init at 0-unstable-2024-10-13
Date: Sat, 26 Oct 2024 10:15:27 +0000
Message-ID: <348336.rc1817768271@nixpkgs.nixlore.dev>
In-Reply-To: <348336.patch.e2dac786f09e@nixpkgs.nixlore.dev>
References: <348336@nixpkgs.nixlore.dev> <348336.patch.e2dac786f09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348336#discussion_r1817768271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +      patchelf $out/${buildType}/libGLESv2.so --set-rpath "${rpath}" --add-needed libGL.so.1
> +      patchelf $out/${buildType}/chrome-sandbox --set-interpreter $(cat $NIX_BINTOOLS/nix-support/dynamic-linker)
> +      sed 's/-O0/-O2/' -i $out/cmake/cef_variables.cmake
> +
> +      runHook postInstall
> +    '';
> +  };
> +  buildInputs = [

Does cef really need all of this?
