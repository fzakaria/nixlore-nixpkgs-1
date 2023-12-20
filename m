From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 07:36:03 +0000
Message-ID: <269247.rc1432355124@nixpkgs.nixlore.dev>
In-Reply-To: <269247.rc1432052899@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev> <269247.rc1432052899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#discussion_r1432355124
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srm-cuarzo/package.nix b/pkgs/by-name/sr/srm-cuarzo/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  outputs = ["dev" "out"];
> +
> +  postPatch = ''
> +    sed \
> +      -e "s,/usr/include/drm,${libdrm.dev}/include/drm," \
> +      -e "s,/usr/include/libdrm,${libdrm.dev}/include/libdrm," \
> +      -i src/meson.build

Oh yeah that's a lot better, thanks.
