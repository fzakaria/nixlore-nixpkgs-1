From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce.Ristretto can not open heif images
Date: Sat, 11 Jan 2025 09:35:51 +0000
Message-ID: <372885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372885
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ristretto can not open heif images (nixos 24.11).
libheif is missing in GDK_PIXBUF_MODULE_FILE in postInstall.

My workaround:
```nix
pkgs.xfce.ristretto.overrideAttrs (oldAttrs: rec {
  postInstall = ''
    # Pull in JXL and WebP support for ristretto.
    # In postInstall to run before gappsWrapperArgsHook.
    export GDK_PIXBUF_MODULE_FILE="${
      pkgs.gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
        extraLoaders = with pkgs; [
          libjxl
          librsvg
          webp-pixbuf-loader
          libheif.out
        ];
      }
    }"
  '';
})
```

GDK_PIXBUF_MODULE_FILE seem to be very problematic everywhere
[](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+GDK_PIXBUF_MODULE_FILE&type=issues)

I found no way without recompilation to change it.

It would be great to have for example two packages. The first one ristretto.unwrapped, and the second one ristretto (wrapped), depending on programs.gdk-pixbuf.modulePackages. This one might be built locally.

Another way may be to not override existing GDK_PIXBUF_MODULE_FILE in wrapper if exists. But I am not sure it would work as the variable in all wrapped applications seems to be by default only with svg.

@bobby285271 
@romildo 
@musfay

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372885
