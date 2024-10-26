From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: init at 0-unstable-2024-10-13
Date: Sat, 26 Oct 2024 10:14:01 +0000
Message-ID: <348336.rc1817768123@nixpkgs.nixlore.dev>
In-Reply-To: <348336.patch.e2dac786f09e@nixpkgs.nixlore.dev>
References: <348336@nixpkgs.nixlore.dev> <348336.patch.e2dac786f09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348336#discussion_r1817768123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/linux-wallpaperengine"
> +  ];
> +
> +  preConfigure = ''
> +    patchShebangs .
> +    mkdir -p third_party/cef/
> +    ln -s ${cef-bin} third_party/cef/${cef-bin-name}
> +  '';

This should probably all be done in postPatch
