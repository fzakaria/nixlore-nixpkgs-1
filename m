From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 12:55:38 +0000
Message-ID: <368924.rc1899126312@nixpkgs.nixlore.dev>
In-Reply-To: <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899126312
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    rm $out/bin/libndi.so.${majorVersion}
> +    ln -s $out/lib/libndi.so.${version} $out/bin/libndi.so.${majorVersion}
> +    # Fake ndi version 5 for compatibility with DistroAV (obs plugin using NDI)
> +    ln -s $out/lib/libndi.so.${version} $out/bin/libndi.so.5
> +    mv include examples $out/
> +    mkdir -p $out/share/doc/${pname}-${version}
> +    mv licenses $out/share/doc/${pname}-${version}/licenses
> +    mv documentation/* $out/share/doc/${pname}-${version}/

```suggestion
    mkdir -p $out/share/doc/ndi-6
    mv licenses $out/share/doc/ndi-6/licenses
    mv documentation/* $out/share/doc/ndi-6/
```
There's no need to interpolate the package name here.
