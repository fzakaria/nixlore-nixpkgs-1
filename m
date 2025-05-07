From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: allow commandLineArgs to be set
Date: Wed, 07 May 2025 18:19:28 +0000
Message-ID: <405004.rc2078235203@nixpkgs.nixlore.dev>
In-Reply-To: <405004.patch.890a491aed10@nixpkgs.nixlore.dev>
References: <405004@nixpkgs.nixlore.dev> <405004.patch.890a491aed10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405004#discussion_r2078235203
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -162,7 +163,8 @@ stdenvNoCC.mkDerivation {
>  
>        wrapProgram $out/bin/cursor \
>          --add-flags "--update=false" \
> -        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=x11 --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=x11 --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
> +        --add-flags ${lib.escapeShellArg commandLineArgs}

[nitpick] Consider whether commandLineArgs should support multiple arguments rather than a single string. If multiple flags are expected, using a list or additional parsing logic might improve clarity and handling of edge cases.
```suggestion
        ${lib.concatStringsSep " " (map (arg: "--add-flags " + lib.escapeShellArg arg) commandLineArgs)}
```
