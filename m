From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: fix dangling symlinks
Date: Sun, 26 Jan 2025 19:11:35 +0000
Message-ID: <375291.rc1929845668@nixpkgs.nixlore.dev>
In-Reply-To: <375291.patch.835109e06fad@nixpkgs.nixlore.dev>
References: <375291@nixpkgs.nixlore.dev> <375291.patch.835109e06fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375291#discussion_r1929845668
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
> @@ -101,6 +101,15 @@ stdenv.mkDerivation rec {
> [...]
> +  postFixup = ''
> +    # Recreate library symlinks which ldconfig would have created
> +    for lib in libnvidia-container libnvidia-container-go; do
> +      rm -f "$out/lib/$lib.so"
> +      ln -s "$out/lib/$lib.so.${version}" "$out/lib/$lib.so.1"
> +      ln -s "$out/lib/$lib.so.1" "$out/lib/$lib.so"
> +    done
> +  '';

```suggestion
  # Recreate library symlinks which ldconfig would have created
  postFixup = ''
    for lib in libnvidia-container libnvidia-container-go; do
      rm -f "$out/lib/$lib.so"
      ln -s "$out/lib/$lib.so.${version}" "$out/lib/$lib.so.1"
      ln -s "$out/lib/$lib.so.1" "$out/lib/$lib.so"
    done
  '';
```
nit: it's best to keep comments out of nix strings since they affect the drv hash
