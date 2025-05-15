From: "vodfsh" <vodfsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lenovo-legion-app: can't save settings (read-only file system)
Date: Thu, 15 May 2025 08:15:52 +0000
Message-ID: <407287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407287
X-GitHub-Login: vodfsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I can't save the setting with the gui, pressing the save button generates an error in the log: "Read-only file system"

### Steps to reproduce

1. Open the gui
2. Press the "Save" button at the bottom
3. Check the "Log" tab to see the error

### Expected behaviour

no error, setting should be saved

### Screenshots

_No response_

### Relevant log output
```console
INFO:legion_linux.legion:Trying to save Settings to /nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/share/legion_linux/settings.yaml
Traceback (most recent call last):
  File "/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/bin/.legion_cli-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/lib/python3.12/site-packages/legion_linux/legion_cli.py", line 471, in main
    args.func(legion, **vars(args))
  File "/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/lib/python3.12/site-packages/legion_linux/legion_cli.py", line 359, in set_feature
    if legion.set_feature_to_str_value(name, values):
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/lib/python3.12/site-packages/legion_linux/legion.py", line 1450, in set_feature_to_str_value
    return Feature.set_feature_to_str_value(name, values)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/lib/python3.12/site-packages/legion_linux/legion.py", line 183, in set_feature_to_str_value
    feat.set_str_values(values)
  File "/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/lib/python3.12/site-packages/legion_linux/legion.py", line 1058, in set_str_values
    self.save_by_name(name, fancurve)
  File "/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/lib/python3.12/site-packages/legion_linux/legion.py", line 1053, in save_by_name
    settings.save_to_file(self._name_to_filename(name))
  File "/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/lib/python3.12/site-packages/legion_linux/legion.py", line 75, in save_to_file
    with open(filename, 'w', encoding=DEFAULT_ENCODING) as filepointer:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/z9xc4zrpnj9jykycfv0gks87blqpycry-lenovo-legion-app-0.0.18/share/legion_linux/settings.yaml'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 24.11 (Vicuna), 24.11.20250329.c570c1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/hc0s89bfk3j52scsq7vs7j7bx73ppp6b-source`

### Notify maintainers

@ulrikstrid @i-am-logger @CHN-beta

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407287
