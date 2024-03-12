From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 12 Mar 2024 14:11:56 +0000
Message-ID: <292527.rc1521543118@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1521342011@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1521342011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1521543118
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

using `LD_LIBRARY_PATH` isn't the worst, but it has a global effect for all shared objects and all processes, which is not desirable.

for example -- when building libxml2.2 they set `LD_LIBRARY_PATH` to point to the new `libxm2.2` for tests but also ends up set when running the compiler, which is linked to libxml2.2 but picks up the just built libxml2.2 and then just breaks.

so it is good to avoid it if possible.
