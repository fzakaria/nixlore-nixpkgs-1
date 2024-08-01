From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Thu, 01 Aug 2024 16:51:29 +0000
Message-ID: <267239.rc1700510693@nixpkgs.nixlore.dev>
In-Reply-To: <267239.patch.d8c0280c4120@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev> <267239.patch.d8c0280c4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#discussion_r1700510693
X-GitHub-Login: tomodachi94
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

Is there a reason we don't use `autoPatchelfHook` here?
