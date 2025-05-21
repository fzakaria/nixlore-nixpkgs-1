From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esphome: broken mqtt due to paho v2
Date: Wed, 21 May 2025 11:56:54 +0000
Message-ID: <409387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409387
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

ESPHome still depends on the [paho-mqtt v1](https://github.com/esphome/esphome/blob/dd47d063b50d3df6e751cce473082f4fc8738802/requirements.txt#L5) library. There is an open PR to upgrade it, but it requires more work: https://github.com/esphome/esphome/pull/6662.
This library was removed from nixpkgs in https://github.com/NixOS/nixpkgs/commit/9d43dae293e8e3ca998af2043d29679d6941b301.

Running any MQTT-related `esphome` commands from the current (~2025.4+) version results in the error `ValueError: Unsupported callback API version: version 2.0 added a callback_api_version, see docs/migrations.rst for details`

### Steps to reproduce

1. `esphome logs ./device.yaml`

### Expected behaviour

`esphome` should work fully

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/ikl7mn3swkvg5lkifdpq93fi7v0ps44w-esphome-2025.4.0/bin/.esphome-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/ikl7mn3swkvg5lkifdpq93fi7v0ps44w-esphome-2025.4.0/lib/python3.12/site-packages/esphome/__main__.py", line 1081, in main
    return run_esphome(sys.argv)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ikl7mn3swkvg5lkifdpq93fi7v0ps44w-esphome-2025.4.0/lib/python3.12/site-packages/esphome/__main__.py", line 1068, in run_esphome
    rc = POST_CONFIG_ACTIONS[args.command](args, config)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ikl7mn3swkvg5lkifdpq93fi7v0ps44w-esphome-2025.4.0/lib/python3.12/site-packages/esphome/__main__.py", line 509, in command_logs
    return show_logs(config, args, port)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ikl7mn3swkvg5lkifdpq93fi7v0ps44w-esphome-2025.4.0/lib/python3.12/site-packages/esphome/__main__.py", line 417, in show_logs
    return mqtt.show_logs(
           ^^^^^^^^^^^^^^^
  File "/nix/store/ikl7mn3swkvg5lkifdpq93fi7v0ps44w-esphome-2025.4.0/lib/python3.12/site-packages/esphome/mqtt.py", line 241, in show_logs
    return initialize(config, [topic], on_message, None, username, password, client_id)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ikl7mn3swkvg5lkifdpq93fi7v0ps44w-esphome-2025.4.0/lib/python3.12/site-packages/esphome/mqtt.py", line 48, in initialize
    client = prepare(
             ^^^^^^^^
  File "/nix/store/ikl7mn3swkvg5lkifdpq93fi7v0ps44w-esphome-2025.4.0/lib/python3.12/site-packages/esphome/mqtt.py", line 90, in prepare
    client = mqtt.Client(client_id or "")
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p8j7qcv2hr1v0da0ylfjbxnagvbff59r-python3.12-paho-mqtt-2.1.0/lib/python3.12/site-packages/paho/mqtt/client.py", line 772, in __init__
    raise ValueError(
ValueError: Unsupported callback API version: version 2.0 added a callback_api_version, see docs/migrations.rst for details
```
### Additional context

I saw an attempt to bring paho v1 back https://github.com/NixOS/nixpkgs/pull/400792 that was rejected. So, I assume this issue will not result in the return of v1 as well.
In that case, `esphome` should either be marked as broken, or emit a warning, or at least provide an easy way to create an override.

I had to dig deep into python nixpkgs documentation to find a way to override a single package in `python.pkgs`:
```nix
          (_: prev: {
            # https://nixos.org/manual/nixpkgs/stable/#how-to-override-a-python-package-for-all-python-versions-using-extensions
            pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
              (python-final: python-prev: {
                paho-mqtt = python-final.callPackage ../pkgs/paho-mqtt-1 { };
              })
            ];
          })
```
### System metadata

N/A

### Notify maintainers

@dotlambda  @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409387
