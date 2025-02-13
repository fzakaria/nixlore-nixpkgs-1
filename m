From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Thu, 13 Feb 2025 13:14:39 +0000
Message-ID: <343393.c2656565823@nixpkgs.nixlore.dev>
In-Reply-To: <343393@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#issuecomment-2656565823
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sanderhollaar yep, you're right it doesn't work, because I think right now the library isn't actually installed :)

Sorry, before I was using an overlay from here: https://github.com/tpwrules/nixos-apple-silicon/issues/145 and https://gist.github.com/psanford/1f70a0838c308d28478cf27a9b55c43d and didn't actually look at this pr yet

With my suggested changes, this allows me to use widevine on chromium:
https://bitmovin.com/demos/drm/ shows `Detected chrome, using widevine`
and
```
Encrypted Media Extension – EME
EME is supported by your current browser.

v  widevine
-  playready
-  primetime
-  fairplay
```
Spotify works, and Netflix with my Useragent as well

Could you try using this with my added changes/add them to your local checkout?

 Widevine Aarch64
```nix
inputs = {
    widevine-aarch64 = {
      url = "github:arminius-smh/nixpkgs/widevine-aarch64-test";
    };
}
```
and
```nix
{
  inputs,
  pkgs,
  ...
}:
let
  aarch64-pkgs = import inputs.widevine-aarch64 {
    inherit (pkgs) system;
    config.allowUnfree = true;
  };
in
{
  nixpkgs = {
    overlays = [
      (self: super: {
        widevine-cdm = aarch64-pkgs.widevine-cdm;
      })
    ];
  };
}
```
and
```nix
  programs = {
    chromium = {
      enable = true;
      package = pkgs.chromium.override {
        enableWideVine = true;
      };
    };
  };
```
~~Firefox unfortunatly is stuck on `firefox is installing components needed to play the audio or video on this page. Please try again later.` for me, but not sure if this is just an issue with my firefox though~~
I think the last comment on the gist I linked to would need to be added manually to firefox, I will try to figure it out later

edit:  firefox needs this to work:
(it needs to be forced to use the already installed library on the system instead of officially installing it from google, or I guess that's what's happening)

 firefox fix
```nix
  nixpkgs = {
    overlays = [
      (final: prev: {
        firefox = prev.firefox.overrideAttrs (old: {
          buildCommand =
            old.buildCommand
            + ''
              mkdir -p $out/gmp-widevinecdm/system-installed
              ln -s "${pkgs.widevine-cdm}/share/google/chrome/WidevineCdm/_platform_specific/linux_arm64/libwidevinecdm.so" $out/gmp-widevinecdm/system-installed/libwidevinecdm.so
              ln -s "${pkgs.widevine-cdm}/share/google/chrome/WidevineCdm/manifest.json" $out/gmp-widevinecdm/system-installed/manifest.json
              wrapProgram "$oldExe" \
                      --set MOZ_GMP_PATH "$out/gmp-widevinecdm/system-installed"
            '';
        });
      })
    ];
  };
```
I really don't know why, but apparently MOZ_GMP_PATH needs to be in the structure "PATH/gmp-widevinecdm/system-installed" with manifest.json and the libwidevinecdm.so in it to work

asahi also sets the following firefox prefs, doable easy with the hm module:
```nix
programs.firefox.profiles.<name>.settings.={
            "media.gmp-widevinecdm.version" = "system-installed";
            "media.gmp-widevinecdm.visible" = true;
            "media.gmp-widevinecdm.enabled" = true;
            "media.gmp-widevinecdm.autoupdate" = false;
            "media.eme.enabled" = true;
            "media.eme.encrypted-media-encryption-scheme.enabled" = true;

};
```
The first one however doesn't exist on my system and isn't settable, the other ones are good to set as far as I can see
