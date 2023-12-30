From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sat, 30 Dec 2023 10:22:24 +0000
Message-ID: <277661.rc1438546382@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1438545843@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1438545843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1438546382
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hidapi=${hidapi}/lib/
> +    test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
> +    sed -i -e "s|libhidapi|$hidapi/libhidapi|" src/hhd/controller/lib/hid.py
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/udev/
> +    cp -r $src/usr/lib/udev/rules.d $out/lib/udev/rules.d

Not all udev rules are meant to be copied for install. 

Only the non-user variant should if `hhd` runs as a system service, otherwise you introduce a tiny vulnerability and expand the scope of permissions.
