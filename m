From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Sun, 16 Feb 2025 12:39:30 +0000
Message-ID: <375229.rc1957316541@nixpkgs.nixlore.dev>
In-Reply-To: <375229.rc1949501688@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev> <375229.rc1949501688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#discussion_r1957316541
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    mkdir -p $out/{usr/share/boxflat,lib/udev/rules.d,share/icons}
> +    cp -r data "$out/usr/share/boxflat/"
> +    cp -r icons $out/share/icons/hicolor
> +    cp udev/99-boxflat.rules "$out/lib/udev/rules.d/"
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/boxflat" \

```
[nix-shell:~/.cache/nixpkgs-review/pr-375229-2/nixpkgs]$ ls -lah result/bin/
total 80K
dr-xr-xr-x 1 root root  198 Jan  1  1970 .
dr-xr-xr-x 1 root root   50 Jan  1  1970 ..
-r-xr-xr-x 2 root root  20K Jan  1  1970 boxflat
-r-xr-xr-x 2 root root  20K Jan  1  1970 .boxflat-wrapped
-r-xr-xr-x 2 root root  16K Jan  1  1970 .boxflat-wrapped_
-r-xr-xr-x 2 root root  20K Jan  1  1970 ..boxflat-wrapped-wrapped
-r-xr-xr-x 2 root root 1,2K Jan  1  1970 ...boxflat-wrapped-wrapped-wrapped
```
Seems to be tripple(?) wrapped.
Using these options fixes this for me:
```nix
  dontWrapGApps = true;
  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
    makeWrapperArgs+=(--add-flags "--data-path $out/usr/share/boxflat/data")
  '';
```
