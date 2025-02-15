From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-seahorse: init at 6.4.0
Date: Sat, 15 Feb 2025 12:35:23 +0000
Message-ID: <381413.c2660901022@nixpkgs.nixlore.dev>
In-Reply-To: <381413@nixpkgs.nixlore.dev>
References: <381413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381413#issuecomment-2660901022
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to get it working: (signing and asymmetric encryption tested) I added `libcryptui` and `gcr` as GSettings schemas.
> 
> ```nix
> environment.sessionVariables = {
>     XDG_DATA_DIRS = [(pkgs.glib.getSchemaDataDirPath nemo-seahorse) (pkgs.glib.getSchemaDataDirPath pkgs.nemo) (pkgs.glib.getSchemaDataDirPath pkgs.libcryptui) (pkgs.glib.getSchemaDataDirPath pkgs.gcr)];
>   };
> ```
> 
> Maybe adding the packages to `services.xserver.desktopManager.gnome.extraGSettingsOverridePackages` could work too.

Still requires a reboot on my machine, but it's working with:
```nix
{ pkgs, ... }:
let
  nemo-seahorse = (pkgs.callPackage ./nemo-seahorse.nix { });
in
{
  environment.systemPackages = [
    (pkgs.nemo-with-extensions.override {
      extensions = [ nemo-seahorse ];
    })
  ];
  services.xserver.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
    nemo
    gcr
    libcryptui
  ] ++ [ nemo-seahorse ];
}
```

Thanks for your help!
