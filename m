From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 0-unstable-2024-08-05
Date: Sat, 24 Aug 2024 16:17:32 +0000
Message-ID: <322226.rc1730036103@nixpkgs.nixlore.dev>
In-Reply-To: <322226.rc1729572602@nixpkgs.nixlore.dev>
References: <322226@nixpkgs.nixlore.dev> <322226.rc1729572602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322226#discussion_r1730036103
X-GitHub-Login: ahoneybun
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

I'm not quite sure about how to go about that but I'm not against if someone does it as long as it works.
