From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Fri, 20 Jun 2025 12:08:31 +0000
Message-ID: <374302.rc2158811226@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2091897236@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2091897236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2158811226
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> +index fd29a9f..56f89dd 100644
> +--- a/applets/meson.build
> ++++ b/applets/meson.build
> +@@ -4,7 +4,6 @@ if vala_panel_found
> +     vpp = shared_module('appmenu', vp_sources, libres,
> +                     dependencies: [appmenu_dep, vp],
> +                     install: true,
> +-                    install_dir: vp_applets_libdir

If we enable all `enable*` flags, the output path looks like

```
/nix/store/ns1c59zkrjv714fk536l6qj5k4b63gkk-vala-panel-appmenu-25.04
├── include
│   ├── appmenu-glib-translator
│   │   └── importer.h
│   └── appmenu-gtk-parser
│       ├── appmenu-gtk-action-group.h
│       ├── appmenu-gtk-menu-shell.h
│       └── appmenu-gtk-parser.h
├── lib
│   ├── girepository-1.0
│   │   └── AppmenuGLibTranslator-24.02.typelib
│   ├── jayatana
│   │   ├── libjayatanaag.so
│   │   └── libjayatana.so
│   ├── libappmenu-budgie.so
│   ├── libappmenu-glib-translator.so -> libappmenu-glib-translator.so.0
│   ├── libappmenu-glib-translator.so.0 -> libappmenu-glib-translator.so.24.02
│   ├── libappmenu-glib-translator.so.24.02
│   ├── libappmenu-gtk3-parser.so -> libappmenu-gtk3-parser.so.0
│   ├── libappmenu-gtk3-parser.so.0 -> libappmenu-gtk3-parser.so.24.02
│   ├── libappmenu-gtk3-parser.so.24.02
│   ├── libappmenu-gtk-module.so
│   ├── libappmenu-mate.so
│   ├── libappmenu-xfce.so
│   └── pkgconfig
│       ├── appmenu-glib-translator.pc
│       └── appmenu-gtk3-parser.pc
├── libexec
│   └── vala-panel
│       └── appmenu-registrar
└── share
    ├── budgie-desktop
    │   └── plugins
    │       └── budgie-appmenu-plugin
    │           └── appmenu-budgie.plugin
    ├── dbus-1
    │   └── services
    │       └── com.canonical.AppMenu.Registrar.service
    ├── doc
    │   ├── appmenu-gtk-module
    │   │   ├── AUTHORS
    │   │   ├── README.md
    │   │   └── TODO
    │   └── vala-panel-appmenu
    │       └── README.md
    ├── gir-1.0
    │   └── AppmenuGLibTranslator-24.02.gir
    ├── glib-2.0
    ├── gsettings-schemas
    │   └── vala-panel-appmenu-25.04
    │       └── glib-2.0
    │           └── schemas
    │               ├── org.appmenu.gtk-module.gschema.xml
    │               └── org.valapanel.appmenu.gschema.xml
    ├── java
    │   ├── jayatanaag.jar
    │   └── jayatana.jar
    ├── licenses
    │   ├── appmenu-gtk-module
    │   │   └── LICENSE
    │   └── vala-panel-appmenu
    │       └── LICENSE
    ├── locale
    │     does not matter, a lot of LC_MESSAGES/vala-panel-appmenu.mo
    ├── mate-panel
    │   └── applications
    │       └── org.vala-panel.appmenu.mate-panel-applet
    ├── vala
    │   └── vapi
    │       ├── appmenu-glib-translator.deps
    │       └── appmenu-glib-translator.vapi
    └── xfce
        └── panel
            └── plugins
                └── appmenu.desktop

427 directories, 232 files
```

That seemed okay to me
