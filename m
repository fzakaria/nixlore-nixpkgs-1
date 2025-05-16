From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 16 May 2025 15:13:53 +0000
Message-ID: <406725.rc2093242649@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2093242649
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    sed -i "s|/usr/lib/nordvpn|$out/bin|g" internal/constants.go
> +
> +    old_ovpn_path='filepath.Join(internal.AppDataPathStatic, "openvpn")'
> +    new_ovpn_path=\"${patchedPkgs.openvpn}/bin/openvpn\"
> +    sed -i "s|$old_ovpn_path|$new_ovpn_path|" daemon/vpn/openvpn/config.go
> +
> +    export LDFLAGS="${builtins.concatStringsSep " " ldflags}"
> +    go build -ldflags "$LDFLAGS" -o bin/nordvpn ./cmd/cli

The `buildGoModule` wrapper is made to build go app. I see that here you're overriding the `buildPhase`, hindering the wrapper mechanism. Wouldn't it be possible to avoid using the `buildPhase` and use exclusively `buildGoModule`?
