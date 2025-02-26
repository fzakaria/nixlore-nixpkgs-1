From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volanta: init at 1.10.10
Date: Wed, 26 Feb 2025 11:28:15 +0000
Message-ID: <385206.rc1971421999@nixpkgs.nixlore.dev>
In-Reply-To: <385206.patch.b571e6d98a0d@nixpkgs.nixlore.dev>
References: <385206@nixpkgs.nixlore.dev> <385206.patch.b571e6d98a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385206#discussion_r1971421999
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +  appImageContents = appimageTools.extractType1 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 rec {
> +  inherit pname version src;
> +  # Installs the .desktop file to the appropriate location so that it can be found by launchers, etc.
> +  # Note: Volanta needs the env variable APPIMAGE=true to be set in order to work at all.
> +  extraInstallCommands = ''

This program seems to also support wayland.
You could add 
```diff
{
  appimageTools,
  fetchurl,
  lib,
+  makeWrapper,
}:
```
Above comments:
`nativeBuildInputs = [ makeWrapper ];`
and to line 20
```nix
wrapProgram $out/bin/volanta \
        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
```
