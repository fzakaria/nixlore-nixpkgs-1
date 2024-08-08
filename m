From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Thu, 08 Aug 2024 05:20:15 +0000
Message-ID: <327976.c2274973663@nixpkgs.nixlore.dev>
In-Reply-To: <327976@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#issuecomment-2274973663
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 327976` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- python312Packages.libarcus: plain log <https://termbin.com/zwof>
- python312Packages.libsavitar: plain log <https://termbin.com/pcra>
- python312Packages.pynest2d: plain log <https://termbin.com/wwyy>
- python312Packages.pyside2-tools: plain log <https://termbin.com/avi7j>
- rcu: log was empty

  4 packages failed to build and are new build failures:

- cura: log was empty
- curaengine: log was empty
- natron: plain log <https://termbin.com/5kde>
- python312Packages.uranium: log was empty

31 packages built:

- freecad
- frescobaldi
- frescobaldi.dist
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- patray
- patray.dist
- python311Packages.libarcus
- python311Packages.libsavitar
- python311Packages.magicgui
- python311Packages.magicgui.dist
- python311Packages.napari
- python311Packages.napari-npe2
- python311Packages.napari-npe2.dist
- python311Packages.napari.dist
- python311Packages.pynest2d
- python311Packages.pyside2
- python311Packages.pyside2-tools
- python311Packages.shiboken2
- python311Packages.sip4
- python311Packages.uranium
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.napari-npe2
- python312Packages.napari-npe2.dist
- python312Packages.pyside2
- python312Packages.shiboken2
- python312Packages.sip4
- renderdoc
- sl1-to-photon
- sl1-to-photon.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

freecad:

got build log for '/nix/store/nq1d28lxaav4caisx1mvdsdl1wk9m6mw-freecad-0.21.2' from 'daemon'
When evaluating attribute ‘freecad’:
warning: build-tools-in-build-inputs
doxygen is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/by-name/fr/freecad/package.nix:80:3:
```
   |
80 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/by-name/fr/freecad/package.nix:80:3:
```
   |
80 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

natron:

warning: build-tools-in-build-inputs
extra-cmake-modules is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/natron/default.nix:66:3:
```
   |
66 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/natron/default.nix:98:5:
```
   |
98 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python311Packages.libarcus:

got build log for '/nix/store/y7jcdz8pyjffri3ypvv0wlwj7p24pbl9-python3.11-libarcus-4.12.0' from 'daemon'
When evaluating attribute ‘python311Packages.libarcus’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libarcus/default.nix:42:
```
   |
42 |     description = "Communication library between internal components for Ultimaker software";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.libsavitar:

got build log for '/nix/store/5j06q6dfzv07jiqadbhyiq9ln3rlmnsf-python3.11-libsavitar-4.12.0' from 'daemon'
When evaluating attribute ‘python311Packages.libsavitar’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libsavitar/default.nix:34:
```
   |
34 |     description = "C++ implementation of 3mf loading with SIP python bindings";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.magicgui.dist:

got build log for '/nix/store/26s7747vkh92ms7i80jxkhkyj41l6mim-python3.11-magicgui-0.5.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.magicgui.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/magicgui/default.nix:44:
```
   |
44 |     description = "Build GUIs from python functions, using magic.  (napari/magicgui)";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.magicgui:

got build log for '/nix/store/jdgpwgrv9van0lvyrw4kcjf93asz3n9l-python3.11-magicgui-0.5.1' from 'daemon'
When evaluating attribute ‘python311Packages.magicgui’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/magicgui/default.nix:44:
```
   |
44 |     description = "Build GUIs from python functions, using magic.  (napari/magicgui)";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.napari.dist:

got build log for '/nix/store/j2w91zh394g7p4b5nick3sl243ghznpk-python3.11-napari-0.4.19.post1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.napari.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/napari/default.nix:106:
```
    |
106 |     description = "Fast, interactive, multi-dimensional image viewer";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.napari:

got build log for '/nix/store/g0dkj8f46cwyxcdkyi9xx9l4h94cqrdj-python3.11-napari-0.4.19.post1' from 'daemon'
When evaluating attribute ‘python311Packages.napari’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/napari/default.nix:106:
```
    |
106 |     description = "Fast, interactive, multi-dimensional image viewer";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.pynest2d:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/1rbny6ld5kb7f0qaz4wh3y3xr37dc1wg-python3.11-pynest2d-4.12.0' from 'daemon'
When evaluating attribute ‘python311Packages.pynest2d’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pynest2d/default.nix:38:
```
   |
38 |     description = "Python bindings for libnest2d";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynest2d/default.nix:40:5:
```
   |
40 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynest2d/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.uranium:

got build log for '/nix/store/misqkbyw4qi9v640avrpvvjq895vyznb-python3.11-uranium-4.12.0' from 'daemon'
When evaluating attribute ‘python311Packages.uranium’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/uranium/default.nix:58:
```
   |
58 |     description = "Python framework for building Desktop applications";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.libarcus:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libarcus/default.nix:42:
```
   |
42 |     description = "Communication library between internal components for Ultimaker software";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.libsavitar:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libsavitar/default.nix:34:
```
   |
34 |     description = "C++ implementation of 3mf loading with SIP python bindings";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.magicgui.dist:

got build log for '/nix/store/ymvlh5vbh6lfjfqsf8yr5ky5bqq26r3b-python3.12-magicgui-0.5.1-dist' from 'daemon'
When evaluating attribute ‘python312Packages.magicgui.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/magicgui/default.nix:44:
```
   |
44 |     description = "Build GUIs from python functions, using magic.  (napari/magicgui)";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.magicgui:

got build log for '/nix/store/78xf3pc6s43hvpsq9k9cb5yc9r5jxnj0-python3.12-magicgui-0.5.1' from 'daemon'
When evaluating attribute ‘python312Packages.magicgui’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/magicgui/default.nix:44:
```
   |
44 |     description = "Build GUIs from python functions, using magic.  (napari/magicgui)";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python312Packages.pynest2d:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pynest2d/default.nix:38:
```
   |
38 |     description = "Python bindings for libnest2d";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynest2d/default.nix:40:5:
```
   |
40 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynest2d/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.uranium:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/uranium/default.nix:58:
```
   |
58 |     description = "Python framework for building Desktop applications";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

renderdoc:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/97q5nijq1p0biwv256ycdk43ik7f4a8r-renderdoc-1.33' from 'daemon'
When evaluating attribute ‘renderdoc’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/renderdoc/default.nix:97:5:
```
   |
97 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
