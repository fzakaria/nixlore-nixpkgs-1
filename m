From: "KennethHoff" <KennethHoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.dasbus: Namespace GLib not available when importing package during runtime
Date: Mon, 06 Jan 2025 19:30:40 +0000
Message-ID: <334089.c2573774098@nixpkgs.nixlore.dev>
In-Reply-To: <334089@nixpkgs.nixlore.dev>
References: <334089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334089#issuecomment-2573774098
X-GitHub-Login: KennethHoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using more-or-less exclusively ChatGPT I was able to create this monster, and it seemingly works

```nix
{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.lnxlink;
  python3Packages = pkgs.python3Packages;
in
{
  # Options for the lnxlink module
  options.lnxlink = {
    enable = lib.mkEnableOption "Enable lnxlink (Effortlessly manage your Linux machine using MQTT)";
  };

  config = lib.mkIf cfg.enable {
    # Ensure the Python package is installed when lnxlink is enabled
    environment.systemPackages = [
      (python3Packages.buildPythonApplication rec {
        pname = "lnxlink";
        version = "2024.8.1";
        pyproject = true;

        src = pkgs.fetchPypi {
          inherit pname version;
          hash = "sha256-cEm+ha4oz5CGe9cqVKX8TAmY7y7GnqMnwVuuNx31EE4=";
        };

        postPatch = ''
          substituteInPlace pyproject.toml \
            --replace-fail "setuptools~=68.0.0" "setuptools" \
            --replace-fail "wheel~=0.40.0" "wheel"
        '';

        nativeBuildInputs = [
          python3Packages.setuptools
          python3Packages.wheel
        ];

        propagatedBuildInputs = [
          python3Packages.pyyaml
          python3Packages.distro
          python3Packages.inotify
          python3Packages.jc
          python3Packages.paho-mqtt
          python3Packages.psutil
          python3Packages.requests
          python3Packages.pygobject3
          python3Packages.speechrecognition
          python3Packages.dasbus
          python3Packages.ewmh
          python3Packages.mss
          python3Packages.numpy
          python3Packages.opencv4
          python3Packages.pulsectl
          python3Packages.xlib
        ];

        meta = {
          description = "Effortlessly manage your Linux machine using MQTT.";
          homepage = "https://github.com/bkbilly/lnxlink";
          license = lib.licenses.mit;
        };
      })
    ];
  };
}

```

```
/home/kennethhoff/dotfiles/nix % lnxlink
usage: lnxlink [-h] [-c CONFIG] [-i] [-e EXCLUDE] [-l {DEBUG,INFO,WARNING,ERROR,CRITICAL}] [-s] [-v]

LNXlink 2024.8.1 bridges this OS with Home Assistant through an MQTT broker.

options:
  -h, --help            show this help message and exit
  -c CONFIG, --config CONFIG
                        Configuration file
  -i, --ignore-systemd  Runs without setting up SystemD service
  -e EXCLUDE, --exclude EXCLUDE
                        Exclude modules from running
  -l {DEBUG,INFO,WARNING,ERROR,CRITICAL}, --logging {DEBUG,INFO,WARNING,ERROR,CRITICAL}
                        Set the logging level
  -s, --setup           Runs only the setup configuration workflow
  -v, --version         Shows current version of LNXlink

Something went wrong, --config condition was not set
/home/kennethhoff/dotfiles/nix % lnxlink -v
2024.8.1

```

It's outdated, but I'll look into that now!
