From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Wed, 24 Jan 2024 21:16:19 +0000
Message-ID: <272353.c1908930061@nixpkgs.nixlore.dev>
In-Reply-To: <272353@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#issuecomment-1908930061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following test case, which revealed the patch was insufficient (there was schema presence check which was not handled) so I pushed a fix.

Unfortunately, it still returns `direct://` no matter what I tried.

```nix
let
  pkgs = import ./. { };

  testSrc = pkgs.writeText "test.py" ''
    import gi
    gi.require_version('Libproxy', '1.0')
    from gi.repository import Libproxy

    url = 'https://github.com/libproxy/libproxy'

    pf = Libproxy.ProxyFactory()
    proxies = pf.get_proxies(url)
    print(proxies)
  '';
in
pkgs.runCommand
  "libproxy-test"
  {
    nativeBuildInputs = [
      pkgs.glib
      pkgs.gobject-introspection # For setup hook
    ];

    buildInputs = [
      (pkgs.python3.withPackages (pp: [
        pp.pygobject3
      ]))
      pkgs.libproxy
    ];
  }
  ''
    export HOME=$(mktemp -d)
    export XDG_CURRENT_DESKTOP=GNOME
    python3 "${testSrc}"
    (
      export XDG_DATA_DIRS=${pkgs.glib.getSchemaDataDirPath pkgs.gsettings-desktop-schemas}
      gsettings set org.gnome.system.proxy mode manual
      gsettings set org.gnome.system.proxy.http host localhost
      gsettings set org.gnome.system.proxy.https host localhost
      gsettings set org.gnome.system.proxy.https port 8080

      # was it set correctly?
      gsettings get org.gnome.system.proxy mode
      gsettings get org.gnome.system.proxy.http host
      gsettings get org.gnome.system.proxy.http port
      gsettings get org.gnome.system.proxy.https host
      gsettings get org.gnome.system.proxy.https port
    )

    # was it written?
    cat ~/.config/glib-2.0/settings/keyfile

    GSETTINGS_BACKEND=keyfile python3 "${testSrc}"

    # touch "$out"
  ''
```
