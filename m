From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dbus-cplusplus aarch64
Date: Mon, 20 Nov 2023 17:02:11 +0000
Message-ID: <268533.c1819465621@nixpkgs.nixlore.dev>
In-Reply-To: <268533@nixpkgs.nixlore.dev>
References: <268533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268533#issuecomment-1819465621
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked
```
let
  buildPkgs = (import
    (nixpkgs_path + /nixos/lib/eval-config.nix)
    {
      system = builtins.currentSystem;
      modules = [{ }];
    }).pkgs;
in
...
          (final: prev: {
            dbus_cplusplus = prev.dbus_cplusplus.overrideAttrs (old: {
              # https://github.com/NixOS/nixpkgs/issues/268533
              postConfigure = ''
                ${buildPkgs.findutils}/bin/find . -type f -exec ${buildPkgs.gnused}/bin/sed -i -e 's^..top_builddir..tools.dbusxx-xml2cpp^${buildPkgs.dbus_cplusplus}/bin/dbusxx-xml2cpp^' {} \;
              '';
            });
          })
```

No patches, etc, just replacing the calls to `-xml2cpp`.

I'm sure there's a better way to refer to non-host packages though, but google and discord failed me.
