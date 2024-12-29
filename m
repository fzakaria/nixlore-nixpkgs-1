From: "globule655" <globule655@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 14:39:58 +0000
Message-ID: <368924.rc1899143581@nixpkgs.nixlore.dev>
In-Reply-To: <368924.rc1899126651@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.rc1899126651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899143581
X-GitHub-Login: globule655
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    mkdir $out
> +    mv bin/${ndiPlatform} $out/bin
> +    for i in $out/bin/*; do
> +      if [ -L "$i" ]; then continue; fi
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$i"
> +    done
> +    patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" $out/bin/ndi-record
> +    patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" $out/bin/ndi-free-audio

Never used this so I will have to  look into it. I will leave this as is for now but will certainly read the docs for future iterations and/or contributions. Thanks for the tip :+1:
