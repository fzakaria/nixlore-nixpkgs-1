From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Fri, 28 Feb 2025 16:45:12 +0000
Message-ID: <384740.rc1975715709@nixpkgs.nixlore.dev>
In-Reply-To: <384740.rc1974056155@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.rc1974056155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1975715709
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib $out/bin
> +    cp -r rooarr-bin/* $out/lib/
> +
> +    # Remove bundled dynamic libraries
> +    rm -f $out/lib/*.so*

BTW, this also happens if i don't delete any of the `.so` files at all. shouldn't that also be the normal behavior? i thought `autoPatchelfHook` is exactly there so it fixes these precompiled binaries.
