From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.dasbus: Namespace GLib not available when importing package during runtime
Date: Mon, 12 Aug 2024 08:54:54 +0000
Message-ID: <334089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334089
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to package [lnxlink](https://github.com/bkbilly/lnxlink). I got it mostly working, but one of the dependencies is `dasbus`. When program tries to import it I get: `Namespace GLib not available`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create `lnxlink` executable with the expression (is this the right term?) below
2. Run with `lnxlink -c lnxlink.yaml`
3. See error

### Expected behavior
No error.

### Additional context
It my first time packaging anything for nix, so I'm not really sure what I'm doing.

`lnxlink.nix`:
```nix
{ lib
, python3Packages
, fetchPypi
}:

python3Packages.buildPythonApplication rec {
  pname = "lnxlink";
  version = "2024.8.1";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash  = "sha256-cEm+ha4oz5CGe9cqVKX8TAmY7y7GnqMnwVuuNx31EE4=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "setuptools~=68.0.0" "setuptools" \
      --replace-fail "wheel~=0.40.0" "wheel"
  '';

  nativeBuildInputs = with python3Packages; [
    setuptools
    wheel
  ];

  propagatedBuildInputs = with python3Packages; [
    pyyaml
    distro
    inotify
    jc
    paho-mqtt
    psutil
    requests
    pygobject3
    speechrecognition
    dasbus
    ewmh
    mss
    numpy
    opencv4
    pulsectl
    xlib
  ];

  meta = with lib; {
    description = "Effortlessly manage your Linux machine using MQTT.";
    homepage = "https://github.com/bkbilly/lnxlink";
    license = licenses.mit;
  };
}
```
  `logs`
```console
INFO:lnxlink:LNXlink 2024.8.1, Python 3.12.4
ERROR:lnxlink:Can't import package dasbus: Namespace GLib not available
ERROR:lnxlink:Can't use DBus for system monitor
INFO:lnxlink:Installing 'dbus-networkdevices>=2024.0.7'...
ERROR:lnxlink:Can't install package dbus-networkdevices
ERROR:lnxlink:Error with addon sys_updates, please remove it from your config: System commands not found for package manager
INFO:lnxlink:Loaded addons: required_restart, bluetooth, temperature, shutdown, disk_usage, microphone_used, mounts, speaker_used, restart, display_env, memory, statistics, camera_used, wifi, interfaces, update, cpu, suspend, active_window, gamepad
INFO:lnxlink:MQTT connection: Connection Accepted.
ERROR:lnxlink:Error with addon WiFi: 'NoneType' object has no attribute 'DBUSNetworkDevices', Traceback (most recent call last):
  File "/nix/store/pk314m2adnjs94pdwjfclgx22ab4sm17-lnxlink-2024.8.1/lib/python3.12/site-packages/lnxlink/__main__.py", line 130, in run_module
    pub_data = method()
               ^^^^^^^^
  File "/nix/store/pk314m2adnjs94pdwjfclgx22ab4sm17-lnxlink-2024.8.1/lib/python3.12/site-packages/lnxlink/modules/wifi.py", line 43, in get_info
    devices = self.lib["dbus_nd"].DBUSNetworkDevices().get_network_devices()
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'DBUSNetworkDevices'

^CINFO:lnxlink:stopped gracefully
INFO:lnxlink:Power Down detected.
INFO:lnxlink:Disconnected from MQTT.
```
ignore `dbus-networkdevices` related errors, I have it in works, but it has the same issues as `dasbus`.

### Notify maintainers
@moni-dz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11pre659698.52ec9ac3b123`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-unstable, plasma-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


took 3s 
~ ❯
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334089
