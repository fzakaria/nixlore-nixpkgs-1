From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce.Ristretto can not open heif images
Date: Sat, 11 Jan 2025 11:05:07 +0000
Message-ID: <372885.c2585204690@nixpkgs.nixlore.dev>
In-Reply-To: <372885@nixpkgs.nixlore.dev>
References: <372885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372885#issuecomment-2585204690
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I tried another way. I generated a package for loaders.cache, based on [](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/programs/gdk-pixbuf.nix):
```nix
{ pkgs, lib, config, ... }:
let
  loaders = with pkgs; [
    webp-pixbuf-loader
    librsvg
    libjxl
    libheif.out
  ];
  loadersCache = pkgs.gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
    extraLoaders = lib.unique config.programs.gdk-pixbuf.modulePackages;
  };
  loadersPkg = pkgs.runCommandLocal "my-gdk-pixbuf-loader-cache" {} ''
    mkdir -p "$out/lib/gdk-pixbuf-2.0/2.10.0"
    ln -s "${loadersCache}" "$out/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
  '';
in
{ 
  programs.gdk-pixbuf.modulePackages = loaders;
  environment.systemPackages = [ (lib.hiPrio loadersPkg) ];
}
```

Then I replaced my ristretto override with:
```nix
pkgs.xfce.ristretto.overrideAttrs (oldAttrs: rec {
  postInstall = ''export GDK_PIXBUF_MODULE_FILE="/run/current-system/sw/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"'';
})
```

That way external configuration of pixbuf loaders is simple.

@SuperSandro2000
