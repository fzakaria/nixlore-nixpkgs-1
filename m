From: "suntropez" <suntropez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python310Packages.pip from `master` fails due to `tomli` missing for `sphinx`
Date: Fri, 03 May 2024 18:44:52 +0000
Message-ID: <308864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308864
X-GitHub-Login: suntropez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build 'nixpkgs/master#python310Packages.pip' --print-out-paths
error: builder for '/nix/store/0p15mappsgjmlzj7nr4ally8qqk3p1hf-python3.10-pip-24.0.drv' failed with exit code 2;
       last 10 log lines:
       >     self.setup_extension(extension)
       >   File "/nix/store/isj7qik9lsw9l20way5g6g7lxyrm29zp-python3.10-sphinx-7.3.7/lib/python3.10/site-packages/sphinx/application.py", line 402, in setup_extension
       >     self.registry.load_extension(self, extname)
       >   File "/nix/store/isj7qik9lsw9l20way5g6g7lxyrm29zp-python3.10-sphinx-7.3.7/lib/python3.10/site-packages/sphinx/registry.py", line 456, in load_extension
       >     raise ExtensionError(__('Could not import extension %s') % extname,
       > sphinx.errors.ExtensionError: Could not import extension sphinx.builders.changes (exception: No module named 'tomli')
       >
       > Extension error:
       > Could not import extension sphinx.builders.changes (exception: No module named 'tomli')
       > /nix/store/558iw5j1bk7z6wrg8cp96q2rx03jqj1v-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/0p15mappsgjmlzj7nr4ally8qqk3p1hf-python3.10-pip-24.0.drv'.
```

`python39Packages.pip` seemingly as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308864
