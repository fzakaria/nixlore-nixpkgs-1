From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Sun, 10 Mar 2024 15:08:22 +0000
Message-ID: <281710.c1987263584@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-1987263584
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT – Incorrect explanation
> I think I know why this is happening: the Firefox wrapper calls `lib.getBin` on each of the packages in `nativeMessagingHosts`. I checked `plasma-browser-integration` and `tridactyl-native`, they both don't have a `bin` output defined, nor any other specific output, which IIRC means that everything that is built is put in the default `out` output that a derivation normally gives you. The native messenger files actually live in the `lib` directory.
>
> What this means is that the wrapper script cannot find the native messaging files in the packages because it's looking in the wrong output.
>
> ```diff
> modified   pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -70,7 +70,7 @@ let
>              [pkg]
>            else [];
>  
> -      allNativeMessagingHosts = builtins.map lib.getBin (
> +      allNativeMessagingHosts =
>          nativeMessagingHosts
>            ++ deprecatedNativeMessagingHost "enableBrowserpass" browserpass
>            ++ deprecatedNativeMessagingHost "enableBukubrow" bukubrow
> @@ -82,8 +82,7 @@ let
>            ++ deprecatedNativeMessagingHost "enableKeePassXC" keepassxc
>            ++ (if extraNativeMessagingHosts != []
>                  then lib.warn "The extraNativeMessagingHosts argument for the Firefox wrapper is deprecated, please use `nativeMessagingHosts`" extraNativeMessagingHosts
> -                else [])
> -       );
> +                else []);
>  
>        libs =   lib.optionals stdenv.isLinux [ udev libva mesa libnotify xorg.libXScrnSaver cups pciutils ]
>              ++ lib.optional pipewireSupport pipewire
> ```
>
> should fix this.

`lib.getBin` and co all fall back to the `out` output if the one they're looking for is not there, and the default output if there's no `out` output.

Though it would have no impact on the current issue, `lib.getBin` should be replaced by `lib.getLib`.

In the meantime, users of Home Manager can work around this by something like:
```nix
{ pkgs, ... }: {
  home.file.".mozilla/native-messaging-hosts" = {
    recursive = true;
    source = let
      nativeMessagingHosts = with pkgs; [
        plasma5Packages.plasma-browser-integration
        tridactyl-native
      ];
    in pkgs.runCommandLocal "native-messaging-hosts" { } ''
      mkdir $out
      for ext in ${toString nativeMessagingHosts}; do
          ln -sLt $out $ext/lib/mozilla/native-messaging-hosts/*
      done
    '';
  };
}
```
in their Home Manager configuration.
