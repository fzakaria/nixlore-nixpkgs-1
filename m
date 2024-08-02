From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Fri, 02 Aug 2024 09:36:12 +0000
Message-ID: <267239.rc1701595918@nixpkgs.nixlore.dev>
In-Reply-To: <267239.rc1700510693@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev> <267239.rc1700510693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#discussion_r1701595918
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    patchelf --add-rpath '${lib.makeLibraryPath [
> +      xorg.libX11
> +      xorg.libXi
> +      xorg.libXcursor
> +      xorg.libXrandr
> +      vulkan-loader
> +    ]}' "$out/bin/veloren-voxygen"
> +  '';

There's just not much to gain: I'd still have to specify the dependencies and it would also patch the other binary, which is unnecessary.

It would be useful if it could fail on a missing library, but I don't think it can detect them due to the way these are loaded at runtime depending on the platform.
