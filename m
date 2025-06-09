From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 01:32:28 +0000
Message-ID: <415100.rc2134902264@nixpkgs.nixlore.dev>
In-Reply-To: <415100@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2134902264
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsideswap-client/package.nix b/pkgs/by-name/li/libsideswap-client/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Test gdk_registry_cache::tests::basic hangs in Nix build invironment.
> +  doCheck = false;
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp target/${stdenv.hostPlatform.rust.rustcTargetSpec}/release/libsideswap_client.so $out/lib/
> +  '';

Yes it does. I removed the `installPhase` field. Thanks!
