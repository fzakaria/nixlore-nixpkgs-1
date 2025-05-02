From: "bddap" <bddap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Fri, 02 May 2025 00:38:04 +0000
Message-ID: <322970.c2846066014@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2846066014
X-GitHub-Login: bddap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those searching for a non-flatpack workaround, I got screenshare working by wrapping the zoom binary in an FHSEnv. Semi gross :)
```nix
{
  buildFHSUserEnv,
  zoom-us,
  xdg-desktop-portal,
  ...
}:
let
  zoomInJail = buildFHSUserEnv {
    name = "zoom";

    # zoom is hard-coded to check for xdg-desktop-portal at /usr/libexec/xdg-desktop-portal
    extraBuildCommands = ''
      mkdir -p $out/usr/libexec
      ln -s ${xdg-desktop-portal}/libexec/xdg-desktop-portal \
            $out/usr/libexec/xdg-desktop-portal
    '';

    runScript = "${zoom-us}/bin/zoom";
  };
in
zoom-us.overrideAttrs (old: {
  postFixup =
    old.postFixup
    + ''
      # replace the zoom binary with the fhs version
      cp ${zoomInJail}/bin/zoom $out/bin/zoom
    '';
})
```
Using `overrideAttrs` this way keeps the `Zoom.desktop` file pointing to the right binary.

As an added bonus, with this approach you can screenshare twice during the same meeting! Technology has come so far.

btw, you might need `xdg-desktop-portal` and `xdg-desktop-portal-<your-graphical-shell>` daemons running for this to work; I'm not really sure, maybe pipewire too.
