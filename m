From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 12 Mar 2024 13:39:49 +0000
Message-ID: <292527.rc1521485225@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1521342011@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1521342011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1521485225
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  postFixup = ''
> +    substituteInPlace $out/share/applications/tana.desktop \
> +      --replace "Exec=tana" "Exec=$out/bin/tana" \
> +      --replace "Name=tana" "Name=Tana"
> +    makeWrapper $out/lib/tana/Tana $out/bin/tana \
> +      --set LD_LIBRARY_PATH ${lib.makeLibraryPath glLibs} \
> +      --suffix LD_LIBRARY_PATH : $out/lib/tana

> if the RPATHS are correct dlopen will work fine. having to use `LD_LIBRARY_PATH` means that the RPATHs are not correct so something was missing.
> 
> if you use:
> 
> ```nix
> # add RPATHs to all shared objects
> appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") glLibs ++ [ "${placeholder "out"}/lib/tana" ];
> ```
> 
> that should be equivalent to what you have in `LD_LIBRARY_PATH`

It is indeed working (I modified the derivation once again). I don't know what I was doing wrong before. Even though I have an idea of what's happening behind the scenes, the amount of black magic involved in the autoPatchelfHook is amazing.

Thanks a lot for your inputs! I removed the wrapper completely and reverted back to the default symbolic link which was present in the original package.
