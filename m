From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing icons in Gajim
Date: Sun, 28 Jul 2024 07:54:41 +0000
Message-ID: <330506.c2254382586@nixpkgs.nixlore.dev>
In-Reply-To: <330506@nixpkgs.nixlore.dev>
References: <330506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330506#issuecomment-2254382586
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I'm testing it with a flake based on the package in nixpkgs, does that matter?
```nix
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:werner291/nixpkgs?ref=master";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      enableJingle = true;
      enableE2E = true;
      enableSecrets = true;
      enableRST = true;
      enableSpelling = true;
      enableUPnP = true;
      enableAppIndicator = true;
    in
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixpkgs-fmt;

      packages.x86_64-linux.default = with pkgs; with gst_all_1; python3.pkgs.buildPythonApplication {
        pname = "gajim";
        version = "1.9.2";

        src = ./.; # This is just the Gajim repo

        format = "pyproject";

        buildInputs = [
          gtk3
          gnome.adwaita-icon-theme
          gnome-icon-theme-symbolic # <- Note my addition here
          gtksourceview4
          glib-networking
        ] ++ lib.optionals enableJingle [ farstream gstreamer gst-plugins-base gst-libav gst-plugins-good libnice ]
        ++ lib.optional enableSecrets libsecret
        ++ lib.optional enableSpelling gspell
        ++ lib.optional enableUPnP gupnp-igd
        ++ lib.optional enableAppIndicator libappindicator-gtk3;

        nativeBuildInputs = [
          gettext
          wrapGAppsHook3
          gobject-introspection
        ];

        dontWrapGApps = true;

        preFixup = ''
          makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
        '';

        propagatedBuildInputs = with python3.pkgs; [
          nbxmpp
          pygobject3
          dbus-python
          pillow
          css-parser
          precis-i18n
          keyring
          setuptools
          packaging
          gssapi
          omemo-dr
          qrcode
          sqlalchemy
          emoji
        ] ++ lib.optionals enableE2E [ pycrypto python-gnupg ]
        ++ lib.optional enableRST docutils;
        #         ++ extraPythonPackages python3.pkgs;

        #   nativeCheckInputs = with pkgs;[ xvfb-run dbus ];

        preBuild = ''
          python pep517build/build_metadata.py -o dist/metadata
        '';

        postInstall = ''
          python pep517build/install_metadata.py dist/metadata --prefix=$out
        '';

        checkPhase = with pkgs; ''
          xvfb-run dbus-run-session \
          --config-file=${dbus}/share/dbus-1/session.conf \
          ${python3.interpreter} -m unittest discover -s test/gui -v
          ${python3.interpreter} -m unittest discover -s test/common -v
        '';

        # test are broken in 1.7.3, 1.8.0
        doCheck = false;

        # necessary for wrapGAppsHook3
        strictDeps = false;

        meta = {
          homepage = "http://gajim.org/";
          description = "Jabber client written in PyGTK";
          license = lib.licenses.gpl3Plus;
          maintainers = with lib.maintainers; [ raskin abbradar ];
          downloadPage = "http://gajim.org/download/";
          platforms = lib.platforms.linux;
          mainProgram = "gajim";
        };

        GIO_EXTRA_MODULES = [ "${pkgs.glib-networking.out}/lib/gio/modules" ];

      };
    };
}
```
