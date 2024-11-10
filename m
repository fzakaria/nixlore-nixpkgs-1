From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfn-electron: init at 2.1.2
Date: Sun, 10 Nov 2024 10:15:30 +0000
Message-ID: <353887.rc1835647923@nixpkgs.nixlore.dev>
In-Reply-To: <353887.patch.60190159408f@nixpkgs.nixlore.dev>
References: <353887@nixpkgs.nixlore.dev> <353887.patch.60190159408f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353887#discussion_r1835647923
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfn-electron/package.nix b/pkgs/by-name/gf/gfn-electron/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  postFixup = ''
> +    makeWrapper $out/dist/geforcenow-electron $out/bin/geforcenow-electron \
> +      --add-flags "--no-sandbox --disable-gpu-sandbox" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime}}"
> +
> +    substituteInPlace $out/share/applications/com.github.hmlendea.geforcenow-electron.desktop \
> +      --replace-fail "/opt/geforcenow-electron/geforcenow-electron" "$out/bin/geforcenow-electron" \

See #308324
```suggestion
      --replace-fail "/opt/geforcenow-electron/geforcenow-electron" "geforcenow-electron" \
```
