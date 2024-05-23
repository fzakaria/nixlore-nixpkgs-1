From: "GreatTeacherOni" <GreatTeacherOni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.ddterm: `Please install packages that provide the following files: Handy-1.typelib` error
Date: Thu, 23 May 2024 15:09:08 +0000
Message-ID: <305991.c2127383744@nixpkgs.nixlore.dev>
In-Reply-To: <305991@nixpkgs.nixlore.dev>
References: <305991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305991#issuecomment-2127383744
X-GitHub-Login: GreatTeacherOni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as this PR isn't merged yet, how would I go about an overlay that can be imported into configuration.nix on NixOS?

My configuration.nix looks like this:
```
{ config, pkgs, lib, options, ... }:
{
...
nixpkgs.overlays = [
    (import ./chromium-overlay.nix) # example
    (import ./ddterm-overlay.nix) # this overlay is needed for ddterm until https://github.com/NixOS/nixpkgs/pull/298973 is merged into unstable. See https://github.com/NixOS/nixpkgs/issues/305991
  ];
...  
 }
```
and my ddterm-overlay.nix should probably look something like this (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/extensionOverrides.nix) , but I don't know how to actually write the correct code to inherit the prev stuff and just add the missing parts like `gjs` , `libhandy` and `postFixup` which have to be added or changed:
```
# Add the stuff that is missing and inherit other stuff
{ <inheritted part>
  , gjs # inheritted and needed for ddterm
 , gobject-introspection # inheritted and needed for ddterm
 , libhandy # has to be added (new)
 , vte # inheritted and needed for ddterm
 , wrapGAppsHook # inheritted and needed for ddterm
}:
let
  # Helper method to reduce redundancy
  patchExtension = name: override: super: (super // {
    ${name} = super.${name}.overrideAttrs override;
  });
in
# A set of overrides for automatically packaged extensions that require some small fixes.
# The input must be an attribute set with the extensions' UUIDs as keys and the extension
# derivations as values. Output is the same, but with patches applied.
#
# Note that all source patches refer to the built extension as published on extensions.gnome.org, and not
# the upstream repository's sources.
super: lib.trivial.pipe super [
... (... symbolizes inheritted part)

  (patchExtension "ddterm@amezin.github.com" (old: {
    nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
    buildInputs = [ gjs vte libhandy ];
    postFixup = ''
      patchShebangs "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/com.github.amezin.ddterm"
      wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/com.github.amezin.ddterm"
    '';
  }))

... (... symbolizes inheritted part)
]

```
