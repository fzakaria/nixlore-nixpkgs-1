From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Sat, 27 Jan 2024 15:15:31 +0000
Message-ID: <272353.c1913183974@nixpkgs.nixlore.dev>
In-Reply-To: <272353@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#issuecomment-1913183974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like my test is failing just because there is no network connection in the sandbox. If I run the updated test case on my live system, it detects proxy correctly:
```ShellSession
$ gsettings set org.gnome.system.proxy mode manual
$ gsettings set org.gnome.system.proxy.http host localhost
$ gsettings set org.gnome.system.proxy.https host localhost
$ gsettings set org.gnome.system.proxy.https port 8080
$ PX_DEBUG=1 result/test
(process:137180): pxbackend-DEBUG: 16:03:16.330: px_config_sysconfig_set_config_file: Could not read file /etc/sysconfig/proxy
(process:137180): pxbackend-DEBUG: 16:03:16.330: Active config plugins:
(process:137180): pxbackend-DEBUG: 16:03:16.330:  - config-env
(process:137180): pxbackend-DEBUG: 16:03:16.330:  - config-kde
(process:137180): pxbackend-DEBUG: 16:03:16.330:  - config-gnome
(process:137180): pxbackend-DEBUG: 16:03:16.330:  - config-sysconfig
(process:137180): pxbackend-DEBUG: 16:03:16.334: px_manager_on_network_changed: Network connection changed, clearing pac data
(process:137180): pxbackend-DEBUG: 16:03:16.334: px_manager_constructed: Up and running
(process:137180): pxbackend-DEBUG: 16:03:16.334: px_manager_get_proxies_sync: url=https://github.com/libproxy/libproxy online=1
(process:137180): pxbackend-DEBUG: 16:03:16.334: px_manager_get_proxies_sync: Config[0] = http://localhost:8080
(process:137180): pxbackend-DEBUG: 16:03:16.334: px_manager_get_proxies_sync: Proxy[0] = http://localhost:8080
['http://localhost:8080']
(process:137180): pxbackend-DEBUG: 16:03:16.336: px_config_sysconfig_set_config_file: Could not read file /etc/sysconfig/proxy
(process:137180): pxbackend-DEBUG: 16:03:16.336: Active config plugins:
(process:137180): pxbackend-DEBUG: 16:03:16.336:  - config-env
(process:137180): pxbackend-DEBUG: 16:03:16.336:  - config-kde
(process:137180): pxbackend-DEBUG: 16:03:16.336:  - config-gnome
(process:137180): pxbackend-DEBUG: 16:03:16.336:  - config-sysconfig
(process:137180): pxbackend-DEBUG: 16:03:16.338: px_manager_on_network_changed: Network connection changed, clearing pac data
(process:137180): pxbackend-DEBUG: 16:03:16.338: px_manager_constructed: Up and running
```
And if I disconnect from network, it will fail on my live system the same way as the sandbox:
```ShellSession
$ PX_DEBUG=1 result/test
(process:136949): pxbackend-DEBUG: 16:03:01.921: px_config_sysconfig_set_config_file: Could not read file /etc/sysconfig/proxy
(process:136949): pxbackend-DEBUG: 16:03:01.921: Active config plugins:
(process:136949): pxbackend-DEBUG: 16:03:01.921:  - config-env
(process:136949): pxbackend-DEBUG: 16:03:01.921:  - config-kde
(process:136949): pxbackend-DEBUG: 16:03:01.921:  - config-gnome
(process:136949): pxbackend-DEBUG: 16:03:01.921:  - config-sysconfig
(process:136949): pxbackend-DEBUG: 16:03:01.924: px_manager_on_network_changed: Network connection changed, clearing pac data
(process:136949): pxbackend-DEBUG: 16:03:01.924: px_manager_constructed: Up and running
(process:136949): pxbackend-DEBUG: 16:03:01.924: px_manager_get_proxies_sync: url=https://github.com/libproxy/libproxy online=0
['direct://']
(process:136949): pxbackend-DEBUG: 16:03:01.926: px_config_sysconfig_set_config_file: Could not read file /etc/sysconfig/proxy
(process:136949): pxbackend-DEBUG: 16:03:01.926: Active config plugins:
(process:136949): pxbackend-DEBUG: 16:03:01.926:  - config-env
(process:136949): pxbackend-DEBUG: 16:03:01.926:  - config-kde
(process:136949): pxbackend-DEBUG: 16:03:01.926:  - config-gnome
(process:136949): pxbackend-DEBUG: 16:03:01.926:  - config-sysconfig
(process:136949): pxbackend-DEBUG: 16:03:01.927: px_manager_on_network_changed: Network connection changed, clearing pac data
(process:136949): pxbackend-DEBUG: 16:03:01.927: px_manager_constructed: Up and running
```
Updated test case
```nix
let
  pkgs = import <nixpkgs> { };

  testSrc = pkgs.writeText "test.py" ''
    #!/usr/bin/env python3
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
      pkgs.makeWrapper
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
    export GSETTINGS_BACKEND=keyfile
    export PX_DEBUG=1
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

    # python3 "${testSrc}"

    mkdir -p "$out"
    cp "${testSrc}" "$out/test"
    chmod +x "$out/test"
    patchShebangs --host "$out/test"
    wrapProgram "$out/test" --prefix "GI_TYPELIB_PATH" ":" "${pkgs.libproxy}/lib/girepository-1.0"
  ''
```
And reset the settings with:
```bash
gsettings reset org.gnome.system.proxy mode
gsettings reset org.gnome.system.proxy.http host
gsettings reset org.gnome.system.proxy.https host
gsettings reset org.gnome.system.proxy.https port
```
