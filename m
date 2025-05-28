From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-discord-rpc: init at 0.4.0
Date: Wed, 28 May 2025 02:40:50 +0000
Message-ID: <411588.rc2110764594@nixpkgs.nixlore.dev>
In-Reply-To: <411588.patch.59b7e9b9d1b1@nixpkgs.nixlore.dev>
References: <411588@nixpkgs.nixlore.dev> <411588.patch.59b7e9b9d1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411588#discussion_r2110764594
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpris-discord-rpc/package.nix b/pkgs/by-name/mp/mpris-discord-rpc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    dbus
> +    openssl
> +  ];
> +
> +  postInstall = ''
> +    mkdir --parents $out/etc/systemd/user
> +    substitute $src/mpris-discord-rpc.service $out/etc/systemd/user/mpris-discord-rpc.service \
> +      --replace-fail /usr/bin/mpris-discord-rpc $out/bin/${finalAttrs.meta.mainProgram}

binary name can be hardcoded. Also it should be `${placeholder "out"}` instead of `$out` if I'm not mistaken
