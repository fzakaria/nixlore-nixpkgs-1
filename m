From: "j3hn-prof" <j3hn-prof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python39Packages.pip on upstream NixPkgs 24.05
Date: Sun, 16 Jun 2024 16:03:27 +0000
Message-ID: <320305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320305
X-GitHub-Login: j3hn-prof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

When attempting to build `pip` as part of the `python39` environment, the build fails with an error indicating that the `tomli` module is missing. This issue occurs during the setup of the Sphinx extension.

### Steps to Reproduce

1. Include `pip`, `tomli`, and `sphinx` in the `python39` environment in the Nix expression.
2. Rebuild the NixOS system using `sudo nixos-rebuild switch`.

### Nix Expression

```nix
environment.systemPackages = with pkgs; [
  vim
  wget
  zip
  unzip
  tree
  ranger
  (python39.withPackages (ps: with ps; [
    pip
    tomli
    sphinx
    pyusb
    numpy
    requests
    tkinter
    pyserial
  ]))
  p7zip
  libusb
  android-tools
  rar
  unrar
  nodejs
  dos2unix
];
```

### Error Logs

```
error: builder for '/nix/store/c93zdjvz71h4nqhhdmci86d56j22p9d7-python3.9-pip-24.0.drv' failed with exit code 2;
last 10 log lines:
>     self.setup_extension(extension)
>   File "/nix/store/8n8xsfkgipw24v5gk31g81abjzim3c7q-python3.9-sphinx-7.3.7/lib/python3.9/site-packages/sphinx/application.py", line 402, in setup_extension
>     self.registry.load_extension(self, extname)
>   File "/nix/store/8n8xsfkgipw24v5gk31g81abjzim3c7q-python3.9-sphinx-7.3.7/lib/python3.9/site-packages/sphinx/registry.py", line 456, in load_extension
>     raise ExtensionError(__('Could not import extension %s') % extname,
> sphinx.errors.ExtensionError: Could not import extension sphinx.builders.changes (exception: No module named 'tomli')
>
> Extension error:
> Could not import extension sphinx.builders.changes (exception: No module named 'tomli')
> /nix/store/558iw5j1bk7z6wrg8cp96q2rx03jqj1v-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

### Additional Information
    NixOS version: 24.05.20240507.b211b39
    Nixpkgs channel: nixpkgs-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320305
