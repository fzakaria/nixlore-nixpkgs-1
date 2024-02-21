From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Wed, 21 Feb 2024 20:48:47 +0000
Message-ID: <290458.rc1498293223@nixpkgs.nixlore.dev>
In-Reply-To: <290458.patch.ef364e690682@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev> <290458.patch.ef364e690682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#discussion_r1498293223
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/opt/furmark
> +    cp * $out/opt/furmark -r
> +    for i in $(find $out/opt/furmark -maxdepth 1 -type f -executable); do
> +      makeWrapper "$i" "$out/bin/$(basename "$i")" --chdir "$out/opt/furmark" --prefix LD_LIBRARY_PATH : "${vulkan-loader}/lib"

```suggestion
      makeWrapper "$i" "$out/bin/$(basename "$i")" \
        --chdir "$out/opt/furmark" \
        --prefix LD_LIBRARY_PATH : "${vulkan-loader}/lib"
```
