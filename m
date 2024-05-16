From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goofcord: init at 1.4.2
Date: Thu, 16 May 2024 17:55:11 +0000
Message-ID: <310646.rc1603799129@nixpkgs.nixlore.dev>
In-Reply-To: <310646.patch.fcd9efc71834@nixpkgs.nixlore.dev>
References: <310646@nixpkgs.nixlore.dev> <310646.patch.fcd9efc71834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310646#discussion_r1603799129
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goofcord/package.nix b/pkgs/by-name/go/goofcord/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=UseOzonePlatform,WaylandWindowDecorations,WebRTCPipeWireCapturer}}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
> +      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
> +
> +    # Fix desktop link
> +    substituteInPlace $out/share/applications/goofcord.desktop \
> +      --replace /opt/goofcord/ $out/bin/

Assuming this is for the Exec entry, this should replace to an unqualified command rather than an absolute path. See https://github.com/NixOS/nixpkgs/issues/308324
