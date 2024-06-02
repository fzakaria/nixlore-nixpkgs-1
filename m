From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goofcord: init at 1.4.2
Date: Sun, 02 Jun 2024 16:39:16 +0000
Message-ID: <310646.rc1623551139@nixpkgs.nixlore.dev>
In-Reply-To: <310646.rc1623467769@nixpkgs.nixlore.dev>
References: <310646@nixpkgs.nixlore.dev> <310646.rc1623467769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310646#discussion_r1623551139
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goofcord/package.nix b/pkgs/by-name/go/goofcord/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    chmod -R g-w "$out"
> +
> +    # Wrap the startup command
> +    makeBinaryWrapper $out/opt/GoofCord/goofcord $out/bin/goofcord \
> +      "''${gappsWrapperArgs[@]}" \
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=UseOzonePlatform,WaylandWindowDecorations,WebRTCPipeWireCapturer}}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \

What should it be instead :P (still learning stuff lol)
