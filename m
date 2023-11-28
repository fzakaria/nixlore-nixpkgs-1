From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.8
Date: Tue, 28 Nov 2023 23:57:02 +0000
Message-ID: <270020.c1830964644@nixpkgs.nixlore.dev>
In-Reply-To: <270020@nixpkgs.nixlore.dev>
References: <270020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270020#issuecomment-1830964644
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I tried using this package, the desktop files didn't appear to be installed, so I couldn't open Roblox from the browser. Multi-instance mode also didn't seem to work. As I mentioned [here](https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1720292357), vinegar's Makefile ensures that these desktop files are installed and that multi-instance support works.
> 
> I tested a change by adding the following lines to the derivation:
> 
> ```
> makeFlags = [
>   "PREFIX=$(out)"
> ];
> 
> buildPhase = ''
>   runHook preBuild
>   make $makeFlags
>   runHook postBuild
> '';
> 
> installPhase = ''
>   runHook preInstall
>   make install $makeFlags
>   runHook postInstall
> '';
> ```
> 
> This makes the package use vinegar's Makefile and everything seems to work properly with this change. With this change, `wayland` and `vulkan-headers` are not required in build inputs because vinegar's Makefile [defaults](https://github.com/vinegarhq/vinegar/blob/f359d9ce7e20096679dfbf910914a42622a071cf/Makefile#L14) to building without wayland support and without vulkan support.
> 
> ~I also don't think `wine` needs to be in build inputs because vinegar does not seem to depend on wine at compile-time (I was able to build without wine in build inputs)~

Did this
