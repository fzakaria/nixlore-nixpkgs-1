From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedriver: doesn't work on KDE plasma - TLS/SSL support not available; install glib-networking
Date: Fri, 03 May 2024 16:40:49 +0000
Message-ID: <308666.c2093375463@nixpkgs.nixlore.dev>
In-Reply-To: <308666@nixpkgs.nixlore.dev>
References: <308666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308666#issuecomment-2093375463
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @Yeshey and thanks for reporting this!
> 
> The `wrapGAppsHook` is [already there](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/on/onedriver/package.nix) although it is only available in the `unstable` channel for now, can you please test if the derivation from nixpkgs-unstable works for you? If not, I will add the missing dependency and make a PR asap :)
> 
> As for the GIO_EXTRA_MODULES variable I am not sure there is something I can do at the derivation level.

Thanks @massix, I can confirm the version on the unstable channel doesn't crash with `no gsettings schemas are installed on the system`, but without the `GIO_EXTRA_MODULES` variable set the error `TLS/SSL support not available; install glib-networking` is still present.
I tried to wrap it by adding this line in the end of the postInstall script
```nix
wrapProgram "$out/bin/onedriver-launcher" --set GIO_EXTRA_MODULES ${glib-networking.out}/lib/gio/modules
```

but it didn't fix it, running `cat $(which onedriver-launcher)` now shows two GIO_EXTRA_MODULES variables set tho
```nix
[...]
makeCWrapper '/nix/store/8520msjgyj74wfz8apn89m4bjcc156by-onedriver-0.14.1/bin/.onedriver-launcher-wrapped_' \
    --inherit-argv0 \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/dykpd7s69f2rfhdjmgc187r3ai0xkpgk-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/xrp3b987wmblhv444xk7aa6v24rgq6am-glib-networking-2.78.0/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/r383rvp49gbkv3d7xzgykf1vycickivj-librsvg-2.57.0/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/6ywqswdc2q57mhysnh3jp6dcbxd62yz4-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0:/nix/store/8d431fhwmpfmf9rnpslx8pn98l151wq9-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/8520msjgyj74wfz8apn89m4bjcc156by-onedriver-0.14.1/share'
[...]
```

I'll keep this open for now because of this problem and update the title

the workaround for now is adding `environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.glib-networking.out}/lib/gio/modules" ];` to the system configuration
