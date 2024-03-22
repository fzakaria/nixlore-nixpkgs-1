From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pulsemeeter
Date: Fri, 22 Mar 2024 11:55:10 +0000
Message-ID: <297762.c2014924441@nixpkgs.nixlore.dev>
In-Reply-To: <297762@nixpkgs.nixlore.dev>
References: <297762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297762#issuecomment-2014924441
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it "working", but upstream hasn't been updated in literally 2 years and there are numerous outstanding bugs. I normally use Pipewire myself, and so I had to switch to Pulseaudio to test it, but if it [crashes when *Firefox* is playing any audio](https://github.com/theRealCarneiro/pulsemeeter/issues/113), I seriously doubt it's at enough of a functional state to be in Nixpkgs.

![Screenshot_20240322_124554](https://github.com/NixOS/nixpkgs/assets/22406910/dbbd5b72-1647-4106-9da2-527da0907349)

Regardless, here's the deriv I came up with so you can use it for now. Note that `noise-suppression-for-voice` and `pulse-vumeter` are unpackaged as of now:
```nix
{
  python3Packages,
  fetchPypi,
  gtk3,
  libappindicator,
  gobject-introspection,
  libpulseaudio,
  # noise-suppression-for-voice,
  ladspaPlugins,
  # pulse-vumeter,
  wrapGAppsHook,
}:
python3Packages.buildPythonPackage rec {
  pname = "pulsemeeter";
  version = "1.2.14";

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-HrrJ+XQFm3v3Z9lWmNtHUCbkX/xvN3h2bCX8nRMBxpk=";
  };

  propagatedBuildInputs = [
    gtk3
    libappindicator
    gobject-introspection
    libpulseaudio
    ladspaPlugins

    python3Packages.pulsectl
    python3Packages.pygobject3
  ];

  nativeBuildInputs = [
    gobject-introspection
    wrapGAppsHook
  ];

  # Check somehow requires pip.
  doCheck = false;
}
```
