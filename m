From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPythonPackage does an incomplete job of wrapping executables
Date: Thu, 10 Jul 2025 01:03:21 +0000
Message-ID: <423927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423927
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my derivation that *almost* works:
```nix
{
  lib,
  python3,
  fetchPypi,
  python3Packages,
#  glib,
}:

let
  pname = "workrave_break_info";
  version = "0.1.1";
in
python3.pkgs.buildPythonPackage {
  inherit pname version;
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-43b5YwTFp4GvG6usq3x7blTXK2mn/O1GtZJ+mNakezU=";
  };

  build-system = [ python3Packages.setuptools ];
  dependencies = [ python3Packages.dasbus ];

  pythonImportsCheck = [
    "workrave_break_info"
  ];

  # makeWrapperArgs = [ "--set" "GI_TYPELIB_PATH" "${glib.out}/lib/girepository-1.0" ];

  meta = {
    homepage = "https://pypi.org/project/workrave-break-info/";
    description = "Allows info from Workrave timers to appear in tools like Waybar, etc.";
    license = lib.licenses.gpl3;
    maintainers = [ ];
  };
}
```
I installed this via an overlay.

The pyproject.toml for this package includes the following lines:
```toml
[project.scripts]
workrave-break-info = "workrave_break_info:main"
```
so that in addition to installing the Python module, it installs the script `workrave-break-info`. Unfortunately, when I run `workrave-break-info --help`, this is what I get:
```
Traceback (most recent call last):
  File "/nix/store/kajzq6zlv3adni3lf5hbi9vqwpg809ff-python3.12-workrave_break_info-0.1.1/bin/.workrave-break-info-wrapped", line 6, in <module>
    from workrave_break_info import main
  File "/nix/store/sf0cmb9yc6lpq2ljaxg1b5gj54mbv5np-python3-3.12.11-env/lib/python3.12/site-packages/workrave_break_info.py", line 3, in <module>
    from dasbus.connection import SessionMessageBus
  File "/nix/store/sf0cmb9yc6lpq2ljaxg1b5gj54mbv5np-python3-3.12.11-env/lib/python3.12/site-packages/dasbus/connection.py", line 27, in <module>
    from dasbus.client.proxy import ObjectProxy, InterfaceProxy
  File "/nix/store/sf0cmb9yc6lpq2ljaxg1b5gj54mbv5np-python3-3.12.11-env/lib/python3.12/site-packages/dasbus/client/proxy.py", line 24, in <module>
    from dasbus.client.handler import ClientObjectHandler
  File "/nix/store/sf0cmb9yc6lpq2ljaxg1b5gj54mbv5np-python3-3.12.11-env/lib/python3.12/site-packages/dasbus/client/handler.py", line 29, in <module>
    from dasbus.typing import get_variant, get_variant_type, unwrap_variant
  File "/nix/store/sf0cmb9yc6lpq2ljaxg1b5gj54mbv5np-python3-3.12.11-env/lib/python3.12/site-packages/dasbus/typing.py", line 28, in <module>
    gi.require_version("GLib", "2.0")
  File "/nix/store/sf0cmb9yc6lpq2ljaxg1b5gj54mbv5np-python3-3.12.11-env/lib/python3.12/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace GLib not available
```
Now as you might guess from the commented out parts of the derivation, there is a workaround. Instead of treating `dasbus` as a black box whose inner workings I need not care about, I do what amounts to breaking the [Law of Demeter ](https://en.wikipedia.org/wiki/Law_of_Demeter) and explicitly exploit the dependence of `dasbus` on `glib`, setting `GI_TYPELIB_PATH` in the wrapper to the path containing the typelib files of `glib`. I regard this as a hack because I'm relying on an implementation detail of `dasbus` -- namely its dependence on `glib` -- which in principle subject to change and not the most reliable thing to depend on.

What I would have expected is for the wrapping process to include enough of the environment available from running `nix-shell -p python3Packages.dasbus`, at least the parts pertaining to the `propagatedBuildInputs` from `dasbus`, so that the wrapped version of the script `workrave-break-info` could run as intended. As it stands, the wrapper only accounts for the `bin/` and `lib/python3.12/site-packages` subdirectories of those propagated build inputs, not the subdirectories that would go into `GI_TYPELIB_PATH`.

I don't know if this is an oversight, or if there's some technical reason why this hasn't been done or would screw something else up (maybe cross-compilation?) if it were done. But it's definitely a pain point.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423927
