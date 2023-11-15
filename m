From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-web: init at 0.1.0
Date: Wed, 15 Nov 2023 17:37:23 +0000
Message-ID: <267674.rc1394538919@nixpkgs.nixlore.dev>
In-Reply-To: <267674.rc1394463330@nixpkgs.nixlore.dev>
References: <267674@nixpkgs.nixlore.dev> <267674.rc1394463330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267674#discussion_r1394538919
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-web/package.nix b/pkgs/by-name/ni/nix-web/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --replace 'ExecStart=nix-web' "ExecStart=$out/bin/nix-web"
> +  '';
> +  postInstall = ''
> +    install -m 644 -D nix-web/nix-web.service $out/lib/systemd/system/nix-web.service
> +  '';
> +
> +  cargoBuildFlags = cargoFlags;
> +  cargoTestFlags = cargoFlags;

I considered this, but I think that would cause it to do something unexpected if `cargoBuildFlags` is overridden with something that isn't also a valid/desirable `cargo test` flag.
