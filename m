From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing dialog in GNOME's Image Viewer crashes
Date: Thu, 02 Jan 2025 14:25:18 +0000
Message-ID: <369463.c2567854975@nixpkgs.nixlore.dev>
In-Reply-To: <369463@nixpkgs.nixlore.dev>
References: <369463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369463#issuecomment-2567854975
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `gtk4` is quite widely used, overriding it globally via an overlay would require quite a lot of rebuilds. However, you could add an overlay like this which will override it selectively (hopefully, I did not miss any dependencies – it needs to be replaced consistently in the whole tree):

```nix
(final: prev: {
  xdg-desktop-portal-gnome = prev.xdg-desktop-portal-gnome.override (p:
    let
      gtk4 = p.gtk4.overrideAttrs (attrs: {
        version = "4.16.7";
        src = attrs.src.overrideAttrs {
          outputHash = "sha256-UwPHYk4VpIiAWRud3UM4mvuj3k+5KiGXGVGbsWQs49w=";
        };
      });
    in
    {
      inherit gtk4;
      libadwaita = p.libadwaita.override { inherit gtk4; };
      gnome-desktop = p.gnome-desktop.override { inherit gtk4; };
    });
})
```
