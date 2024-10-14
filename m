From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdrm: xf86drm.h refers to the wrong drm.h
Date: Mon, 14 Oct 2024 01:21:30 +0000
Message-ID: <348171.c2409593009@nixpkgs.nixlore.dev>
In-Reply-To: <348171@nixpkgs.nixlore.dev>
References: <348171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348171#issuecomment-2409593009
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I patched it myself, but the linker does not recognize my override. I will post the code here if anyone wishes to apply it, but my pr won't get approved (or rather won't get looked at) because I have never had a PR looked at and therefore cannot request review.
>
> ```nix
> postInstall = ''
>   sed -i -e 's|<drm.h>|<libdrm/drm.h>|' $dev/include/xf86drm.h
> '';
> ```
>
> There might be more instances of wrong drm paths, I am not familiar enough with the library.
>
> @primeos

Another way to do this would be to fix the paths in the library and the linker so that <drm.h> actually works.
