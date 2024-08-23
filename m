From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 0-unstable-2024-08-05
Date: Fri, 23 Aug 2024 22:29:57 +0000
Message-ID: <322226.rc1729572602@nixpkgs.nixlore.dev>
In-Reply-To: <322226.patch.478f276fa049@nixpkgs.nixlore.dev>
References: <322226@nixpkgs.nixlore.dev> <322226.patch.478f276fa049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322226#discussion_r1729572602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/quick-webapps"
> +  ];
> +
> +  # LD_LIBRARY_PATH can be removed once tiny-xlib is bumped above 0.2.2
> +  postInstall = ''
> +    wrapProgram "$out/bin/${pname}" \
> +      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
> +      --prefix LD_LIBRARY_PATH : ${

Can we avoid LD_LIBRARY_PATH by using patchelf?
