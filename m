From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volanta: init at 1.10.10
Date: Fri, 28 Feb 2025 09:11:27 +0000
Message-ID: <385206.rc1975066445@nixpkgs.nixlore.dev>
In-Reply-To: <385206.patch.b571e6d98a0d@nixpkgs.nixlore.dev>
References: <385206@nixpkgs.nixlore.dev> <385206.patch.b571e6d98a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385206#discussion_r1975066445
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    --replace-fail 'Exec=AppRun' 'Exec=env APPIMAGE=true ${pname}'
> +    wrapProgram $out/bin/volanta \
> +            --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +  '';
> +  meta = {
> +    description = "Easy-to-use smart flight tracker that integrates all your flight data across all major flightsims";
> +    homepage = "https://volanta.app/";
> +    maintainers = with lib.maintainers; [ SirBerg ];

```suggestion
    maintainers = with lib.maintainers; [ SirBerg ];
    mainProgram = "volanta";
```
