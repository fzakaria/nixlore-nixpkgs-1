From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Fri, 03 Oct 2025 17:08:30 +0000
Message-ID: <410629.rc2402687279@nixpkgs.nixlore.dev>
In-Reply-To: <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev> <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#discussion_r2402687279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
> @@ -2,48 +2,75 @@
> [...]
> +  # Debian maintains lots of patches for nvi. Let's include all of them.
> +  prePatch = ''
> +    patches="$patches $(cat ${debian-extras}/patches/series | sed 's|^|${debian-extras}/patches/|')"
> +  '';
> +
>    preConfigure = ''
>      cd build.unix
> +    # mkdir -p /var/tmp/vi.recover

```suggestion
```
