From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: fix pkg-config files
Date: Wed, 13 Dec 2023 21:41:05 +0000
Message-ID: <273652.rc1425914050@nixpkgs.nixlore.dev>
In-Reply-To: <273652.patch.5621fb9e2dc5@nixpkgs.nixlore.dev>
References: <273652@nixpkgs.nixlore.dev> <273652.patch.5621fb9e2dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273652#discussion_r1425914050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -70,12 +66,18 @@ stdenv.mkDerivation rec {
> [...]
> -  ] ++ lib.optional withSystemd "-DWITH_SYSTEMD=ON";
> +    (lib.cmakeBool "WITH_BUNDLED_DEPS" false)
> +    (lib.cmakeBool "WITH_WEBSOCKETS" true)
> +  ] ++ lib.optional withSystemd (lib.cmakeBool "WITH_SYSTEMD" true);
> +
> +  postFixup = ''
> +    echo "Fixing pkg-config files"
> +    sed -i "s|^prefix=.*|prefix=$lib|g" $dev/lib/pkgconfig/*.pc

It would be super awesome if we could fix the cmake file that generates this and upstream it.
