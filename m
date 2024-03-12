From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 12 Mar 2024 12:02:48 +0000
Message-ID: <292527.rc1521342011@nixpkgs.nixlore.dev>
In-Reply-To: <292527.patch.6893d06d3e80@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.patch.6893d06d3e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1521342011
X-GitHub-Login: ghost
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

this is not needed when using autopatchelfhook.
to get autopatchelf hook to add RPATHs to various shared objects use:
```nix
# add RPATHs to all shared objects
appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") [
];
# add RPATH to executable only
runtimeDependencies = [
];
```

see: https://github.com/eliandoran/nixpkgs/blob/e63e189658a3c0c829a8403c4b54e4f2e2fcd857/pkgs/by-name/lu/lunacy/package.nix#L52-L70 for an example.
