From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Thu, 27 Feb 2025 17:35:10 +0000
Message-ID: <384740.rc1974056155@nixpkgs.nixlore.dev>
In-Reply-To: <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1974056155
X-GitHub-Login: 9999years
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

I think there's some libraries in subdirectories, too, so we might want a slightly more expansive glob pattern:

```suggestion
    rm -f $out/lib/**/*.so*
```
