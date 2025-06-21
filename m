From: "DoctorDalek1963" <DoctorDalek1963@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.plyer
Date: Sat, 21 Jun 2025 23:42:36 +0000
Message-ID: <418869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418869
X-GitHub-Login: DoctorDalek1963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Run `nix-build . -A python313Packages.plyer` on a checkout of unstable or master (cc58e7f630a271d335ffc2460e1b064c12d3599b at time of testing) and observe that it fails to build during the`pytestCheckPhase`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300065394

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5jfgfqv8gmbprk81m23fl32lb4xi6s22-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/setup.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation python3.13-plyer-2.1.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'plyer/__init__.py')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
setup.py build flags: ''
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/plyer
copying plyer/utils.py -> build/lib/plyer
copying plyer/__init__.py -> build/lib/plyer
creating build/lib/plyer/facades
copying plyer/facades/accelerometer.py -> build/lib/plyer/facades
copying plyer/facades/audio.py -> build/lib/plyer/facades
copying plyer/facades/barometer.py -> build/lib/plyer/facades
copying plyer/facades/battery.py -> build/lib/plyer/facades
copying plyer/facades/bluetooth.py -> build/lib/plyer/facades
copying plyer/facades/call.py -> build/lib/plyer/facades
copying plyer/facades/camera.py -> build/lib/plyer/facades
copying plyer/facades/compass.py -> build/lib/plyer/facades
copying plyer/facades/cpu.py -> build/lib/plyer/facades
copying plyer/facades/devicename.py -> build/lib/plyer/facades
copying plyer/facades/email.py -> build/lib/plyer/facades
copying plyer/facades/filechooser.py -> build/lib/plyer/facades
copying plyer/facades/flash.py -> build/lib/plyer/facades
copying plyer/facades/gps.py -> build/lib/plyer/facades
copying plyer/facades/gravity.py -> build/lib/plyer/facades
copying plyer/facades/gyroscope.py -> build/lib/plyer/facades
copying plyer/facades/humidity.py -> build/lib/plyer/facades
copying plyer/facades/irblaster.py -> build/lib/plyer/facades
copying plyer/facades/keystore.py -> build/lib/plyer/facades
copying plyer/facades/light.py -> build/lib/plyer/facades
copying plyer/facades/notification.py -> build/lib/plyer/facades
copying plyer/facades/orientation.py -> build/lib/plyer/facades
copying plyer/facades/processors.py -> build/lib/plyer/facades
copying plyer/facades/proximity.py -> build/lib/plyer/facades
copying plyer/facades/screenshot.py -> build/lib/plyer/facades
copying plyer/facades/sms.py -> build/lib/plyer/facades
copying plyer/facades/spatialorientation.py -> build/lib/plyer/facades
copying plyer/facades/storagepath.py -> build/lib/plyer/facades
copying plyer/facades/stt.py -> build/lib/plyer/facades
copying plyer/facades/temperature.py -> build/lib/plyer/facades
copying plyer/facades/tts.py -> build/lib/plyer/facades
copying plyer/facades/uniqueid.py -> build/lib/plyer/facades
copying plyer/facades/vibrator.py -> build/lib/plyer/facades
copying plyer/facades/__init__.py -> build/lib/plyer/facades
copying plyer/facades/brightness.py -> build/lib/plyer/facades
creating build/lib/plyer/platforms
copying plyer/platforms/__init__.py -> build/lib/plyer/platforms
creating build/lib/plyer/platforms/linux
copying plyer/platforms/linux/__init__.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/accelerometer.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/battery.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/cpu.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/devicename.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/email.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/filechooser.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/keystore.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/notification.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/orientation.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/processors.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/screenshot.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/tts.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/uniqueid.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/brightness.py -> build/lib/plyer/platforms/linux
copying plyer/platforms/linux/storagepath.py -> build/lib/plyer/platforms/linux
creating build/lib/plyer/platforms/android
copying plyer/platforms/android/__init__.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/accelerometer.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/audio.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/barometer.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/battery.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/bluetooth.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/call.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/camera.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/compass.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/devicename.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/email.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/filechooser.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/flash.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/gps.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/gravity.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/gyroscope.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/humidity.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/irblaster.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/keystore.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/light.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/notification.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/orientation.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/proximity.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/sms.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/spatialorientation.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/stt.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/temperature.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/tts.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/uniqueid.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/vibrator.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/brightness.py -> build/lib/plyer/platforms/android
copying plyer/platforms/android/storagepath.py -> build/lib/plyer/platforms/android
creating build/lib/plyer/platforms/win
copying plyer/platforms/win/__init__.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/audio.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/battery.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/cpu.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/devicename.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/email.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/filechooser.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/keystore.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/notification.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/screenshot.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/tts.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/uniqueid.py -> build/lib/plyer/platforms/win
copying plyer/platforms/win/storagepath.py -> build/lib/plyer/platforms/win
creating build/lib/plyer/platforms/win/libs
copying plyer/platforms/win/libs/__init__.py -> build/lib/plyer/platforms/win/libs
copying plyer/platforms/win/libs/balloontip.py -> build/lib/plyer/platforms/win/libs
copying plyer/platforms/win/libs/batterystatus.py -> build/lib/plyer/platforms/win/libs
copying plyer/platforms/win/libs/win_api_defs.py -> build/lib/plyer/platforms/win/libs
creating build/lib/plyer/platforms/ios
copying plyer/platforms/ios/__init__.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/accelerometer.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/barometer.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/battery.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/brightness.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/call.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/camera.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/compass.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/email.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/filechooser.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/flash.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/gps.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/gravity.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/gyroscope.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/keystore.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/sms.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/spatialorientation.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/storagepath.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/tts.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/uniqueid.py -> build/lib/plyer/platforms/ios
copying plyer/platforms/ios/vibrator.py -> build/lib/plyer/platforms/ios
creating build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/__init__.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/accelerometer.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/audio.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/battery.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/bluetooth.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/cpu.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/devicename.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/email.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/filechooser.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/keystore.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/notification.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/screenshot.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/storagepath.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/tts.py -> build/lib/plyer/platforms/macosx
copying plyer/platforms/macosx/uniqueid.py -> build/lib/plyer/platforms/macosx
creating build/lib/plyer/platforms/macosx/libs
copying plyer/platforms/macosx/libs/__init__.py -> build/lib/plyer/platforms/macosx/libs
copying plyer/platforms/macosx/libs/osx_motion_sensor.py -> build/lib/plyer/platforms/macosx/libs
copying plyer/platforms/macosx/libs/osx_paths.py -> build/lib/plyer/platforms/macosx/libs
running egg_info
creating plyer.egg-info
writing plyer.egg-info/PKG-INFO
writing dependency_links to plyer.egg-info/dependency_links.txt
writing requirements to plyer.egg-info/requires.txt
writing top-level names to plyer.egg-info/top_level.txt
writing manifest file 'plyer.egg-info/SOURCES.txt'
reading manifest file 'plyer.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*README.rst'
adding license file 'LICENSE'
writing manifest file 'plyer.egg-info/SOURCES.txt'
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        By 2025-Oct-31, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/plyer
copying build/lib/plyer/utils.py -> build/bdist.linux-x86_64/wheel/./plyer
copying build/lib/plyer/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer
creating build/bdist.linux-x86_64/wheel/plyer/facades
copying build/lib/plyer/facades/accelerometer.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/audio.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/barometer.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/battery.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/bluetooth.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/call.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/camera.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/compass.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/cpu.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/devicename.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/email.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/filechooser.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/flash.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/gps.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/gravity.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/gyroscope.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/humidity.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/irblaster.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/keystore.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/light.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/notification.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/orientation.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/processors.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/proximity.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/screenshot.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/sms.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/spatialorientation.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/storagepath.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/stt.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/temperature.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/tts.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/uniqueid.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/vibrator.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
copying build/lib/plyer/facades/brightness.py -> build/bdist.linux-x86_64/wheel/./plyer/facades
creating build/bdist.linux-x86_64/wheel/plyer/platforms
copying build/lib/plyer/platforms/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms
creating build/bdist.linux-x86_64/wheel/plyer/platforms/linux
copying build/lib/plyer/platforms/linux/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/accelerometer.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/battery.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/cpu.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/devicename.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/email.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/filechooser.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/keystore.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/notification.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/orientation.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/processors.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/screenshot.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/tts.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/uniqueid.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/brightness.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
copying build/lib/plyer/platforms/linux/storagepath.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/linux
creating build/bdist.linux-x86_64/wheel/plyer/platforms/android
copying build/lib/plyer/platforms/android/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/accelerometer.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/audio.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/barometer.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/battery.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/bluetooth.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/call.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/camera.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/compass.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/devicename.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/email.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/filechooser.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/flash.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/gps.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/gravity.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/gyroscope.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/humidity.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/irblaster.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/keystore.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/light.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/notification.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/orientation.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/proximity.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/sms.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/spatialorientation.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/stt.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/temperature.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/tts.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/uniqueid.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/vibrator.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/brightness.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
copying build/lib/plyer/platforms/android/storagepath.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/android
creating build/bdist.linux-x86_64/wheel/plyer/platforms/win
copying build/lib/plyer/platforms/win/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/audio.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/battery.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/cpu.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/devicename.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/email.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/filechooser.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/keystore.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/notification.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/screenshot.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/tts.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/uniqueid.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
copying build/lib/plyer/platforms/win/storagepath.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win
creating build/bdist.linux-x86_64/wheel/plyer/platforms/win/libs
copying build/lib/plyer/platforms/win/libs/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win/libs
copying build/lib/plyer/platforms/win/libs/balloontip.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win/libs
copying build/lib/plyer/platforms/win/libs/batterystatus.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win/libs
copying build/lib/plyer/platforms/win/libs/win_api_defs.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/win/libs
creating build/bdist.linux-x86_64/wheel/plyer/platforms/ios
copying build/lib/plyer/platforms/ios/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/accelerometer.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/barometer.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/battery.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/brightness.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/call.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/camera.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/compass.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/email.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/filechooser.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/flash.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/gps.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/gravity.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/gyroscope.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/keystore.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/sms.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/spatialorientation.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/storagepath.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/tts.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/uniqueid.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
copying build/lib/plyer/platforms/ios/vibrator.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/ios
creating build/bdist.linux-x86_64/wheel/plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/accelerometer.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/audio.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/battery.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/bluetooth.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/cpu.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/devicename.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/email.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/filechooser.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/keystore.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/notification.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/screenshot.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/storagepath.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/tts.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
copying build/lib/plyer/platforms/macosx/uniqueid.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx
creating build/bdist.linux-x86_64/wheel/plyer/platforms/macosx/libs
copying build/lib/plyer/platforms/macosx/libs/__init__.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx/libs
copying build/lib/plyer/platforms/macosx/libs/osx_motion_sensor.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx/libs
copying build/lib/plyer/platforms/macosx/libs/osx_paths.py -> build/bdist.linux-x86_64/wheel/./plyer/platforms/macosx/libs
running install_egg_info
Copying plyer.egg-info to build/bdist.linux-x86_64/wheel/./plyer-2.1.0-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/plyer-2.1.0.dist-info/WHEEL
creating 'dist/plyer-2.1.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'plyer/__init__.py'
adding 'plyer/utils.py'
adding 'plyer/facades/__init__.py'
adding 'plyer/facades/accelerometer.py'
adding 'plyer/facades/audio.py'
adding 'plyer/facades/barometer.py'
adding 'plyer/facades/battery.py'
adding 'plyer/facades/bluetooth.py'
adding 'plyer/facades/brightness.py'
adding 'plyer/facades/call.py'
adding 'plyer/facades/camera.py'
adding 'plyer/facades/compass.py'
adding 'plyer/facades/cpu.py'
adding 'plyer/facades/devicename.py'
adding 'plyer/facades/email.py'
adding 'plyer/facades/filechooser.py'
adding 'plyer/facades/flash.py'
adding 'plyer/facades/gps.py'
adding 'plyer/facades/gravity.py'
adding 'plyer/facades/gyroscope.py'
adding 'plyer/facades/humidity.py'
adding 'plyer/facades/irblaster.py'
adding 'plyer/facades/keystore.py'
adding 'plyer/facades/light.py'
adding 'plyer/facades/notification.py'
adding 'plyer/facades/orientation.py'
adding 'plyer/facades/processors.py'
adding 'plyer/facades/proximity.py'
adding 'plyer/facades/screenshot.py'
adding 'plyer/facades/sms.py'
adding 'plyer/facades/spatialorientation.py'
adding 'plyer/facades/storagepath.py'
adding 'plyer/facades/stt.py'
adding 'plyer/facades/temperature.py'
adding 'plyer/facades/tts.py'
adding 'plyer/facades/uniqueid.py'
adding 'plyer/facades/vibrator.py'
adding 'plyer/platforms/__init__.py'
adding 'plyer/platforms/android/__init__.py'
adding 'plyer/platforms/android/accelerometer.py'
adding 'plyer/platforms/android/audio.py'
adding 'plyer/platforms/android/barometer.py'
adding 'plyer/platforms/android/battery.py'
adding 'plyer/platforms/android/bluetooth.py'
adding 'plyer/platforms/android/brightness.py'
adding 'plyer/platforms/android/call.py'
adding 'plyer/platforms/android/camera.py'
adding 'plyer/platforms/android/compass.py'
adding 'plyer/platforms/android/devicename.py'
adding 'plyer/platforms/android/email.py'
adding 'plyer/platforms/android/filechooser.py'
adding 'plyer/platforms/android/flash.py'
adding 'plyer/platforms/android/gps.py'
adding 'plyer/platforms/android/gravity.py'
adding 'plyer/platforms/android/gyroscope.py'
adding 'plyer/platforms/android/humidity.py'
adding 'plyer/platforms/android/irblaster.py'
adding 'plyer/platforms/android/keystore.py'
adding 'plyer/platforms/android/light.py'
adding 'plyer/platforms/android/notification.py'
adding 'plyer/platforms/android/orientation.py'
adding 'plyer/platforms/android/proximity.py'
adding 'plyer/platforms/android/sms.py'
adding 'plyer/platforms/android/spatialorientation.py'
adding 'plyer/platforms/android/storagepath.py'
adding 'plyer/platforms/android/stt.py'
adding 'plyer/platforms/android/temperature.py'
adding 'plyer/platforms/android/tts.py'
adding 'plyer/platforms/android/uniqueid.py'
adding 'plyer/platforms/android/vibrator.py'
adding 'plyer/platforms/ios/__init__.py'
adding 'plyer/platforms/ios/accelerometer.py'
adding 'plyer/platforms/ios/barometer.py'
adding 'plyer/platforms/ios/battery.py'
adding 'plyer/platforms/ios/brightness.py'
adding 'plyer/platforms/ios/call.py'
adding 'plyer/platforms/ios/camera.py'
adding 'plyer/platforms/ios/compass.py'
adding 'plyer/platforms/ios/email.py'
adding 'plyer/platforms/ios/filechooser.py'
adding 'plyer/platforms/ios/flash.py'
adding 'plyer/platforms/ios/gps.py'
adding 'plyer/platforms/ios/gravity.py'
adding 'plyer/platforms/ios/gyroscope.py'
adding 'plyer/platforms/ios/keystore.py'
adding 'plyer/platforms/ios/sms.py'
adding 'plyer/platforms/ios/spatialorientation.py'
adding 'plyer/platforms/ios/storagepath.py'
adding 'plyer/platforms/ios/tts.py'
adding 'plyer/platforms/ios/uniqueid.py'
adding 'plyer/platforms/ios/vibrator.py'
adding 'plyer/platforms/linux/__init__.py'
adding 'plyer/platforms/linux/accelerometer.py'
adding 'plyer/platforms/linux/battery.py'
adding 'plyer/platforms/linux/brightness.py'
adding 'plyer/platforms/linux/cpu.py'
adding 'plyer/platforms/linux/devicename.py'
adding 'plyer/platforms/linux/email.py'
adding 'plyer/platforms/linux/filechooser.py'
adding 'plyer/platforms/linux/keystore.py'
adding 'plyer/platforms/linux/notification.py'
adding 'plyer/platforms/linux/orientation.py'
adding 'plyer/platforms/linux/processors.py'
adding 'plyer/platforms/linux/screenshot.py'
adding 'plyer/platforms/linux/storagepath.py'
adding 'plyer/platforms/linux/tts.py'
adding 'plyer/platforms/linux/uniqueid.py'
adding 'plyer/platforms/macosx/__init__.py'
adding 'plyer/platforms/macosx/accelerometer.py'
adding 'plyer/platforms/macosx/audio.py'
adding 'plyer/platforms/macosx/battery.py'
adding 'plyer/platforms/macosx/bluetooth.py'
adding 'plyer/platforms/macosx/cpu.py'
adding 'plyer/platforms/macosx/devicename.py'
adding 'plyer/platforms/macosx/email.py'
adding 'plyer/platforms/macosx/filechooser.py'
adding 'plyer/platforms/macosx/keystore.py'
adding 'plyer/platforms/macosx/notification.py'
adding 'plyer/platforms/macosx/screenshot.py'
adding 'plyer/platforms/macosx/storagepath.py'
adding 'plyer/platforms/macosx/tts.py'
adding 'plyer/platforms/macosx/uniqueid.py'
adding 'plyer/platforms/macosx/libs/__init__.py'
adding 'plyer/platforms/macosx/libs/osx_motion_sensor.py'
adding 'plyer/platforms/macosx/libs/osx_paths.py'
adding 'plyer/platforms/win/__init__.py'
adding 'plyer/platforms/win/audio.py'
adding 'plyer/platforms/win/battery.py'
adding 'plyer/platforms/win/cpu.py'
adding 'plyer/platforms/win/devicename.py'
adding 'plyer/platforms/win/email.py'
adding 'plyer/platforms/win/filechooser.py'
adding 'plyer/platforms/win/keystore.py'
adding 'plyer/platforms/win/notification.py'
adding 'plyer/platforms/win/screenshot.py'
adding 'plyer/platforms/win/storagepath.py'
adding 'plyer/platforms/win/tts.py'
adding 'plyer/platforms/win/uniqueid.py'
adding 'plyer/platforms/win/libs/__init__.py'
adding 'plyer/platforms/win/libs/balloontip.py'
adding 'plyer/platforms/win/libs/batterystatus.py'
adding 'plyer/platforms/win/libs/win_api_defs.py'
adding 'plyer-2.1.0.dist-info/licenses/LICENSE'
adding 'plyer-2.1.0.dist-info/METADATA'
adding 'plyer-2.1.0.dist-info/WHEEL'
adding 'plyer-2.1.0.dist-info/top_level.txt'
adding 'plyer-2.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed plyer-2.1.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/wsfcsv9zjcliids089yn33y59bj7li1g-python3.13-plyer-2.1.0
checking for references to /build/ in /nix/store/wsfcsv9zjcliids089yn33y59bj7li1g-python3.13-plyer-2.1.0...
patching script interpreter paths in /nix/store/wsfcsv9zjcliids089yn33y59bj7li1g-python3.13-plyer-2.1.0
stripping (with command strip and flags -S -p) in  /nix/store/wsfcsv9zjcliids089yn33y59bj7li1g-python3.13-plyer-2.1.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/h9ssxjnpscnjw86c68jdndz7jkg1zc6v-python3.13-plyer-2.1.0-dist
checking for references to /build/ in /nix/store/h9ssxjnpscnjw86c68jdndz7jkg1zc6v-python3.13-plyer-2.1.0-dist...
patching script interpreter paths in /nix/store/h9ssxjnpscnjw86c68jdndz7jkg1zc6v-python3.13-plyer-2.1.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: plyer
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_notification_notifysend\)\ and\ not\ \(test_uniqueid\) plyer/tests
============================= test session starts ==============================
platform linux -- Python 3.13.4, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
collecting ... 
collected 37 items / 3 deselected / 34 selected                                

plyer/tests/test_audio.py ..                                             [  5%]
plyer/tests/test_battery.py .....                                        [ 20%]
plyer/tests/test_bluetooth.py ..                                         [ 26%]
plyer/tests/test_cpu.py ....                                             [ 38%]
plyer/tests/test_devicename.py ...                                       [ 47%]
plyer/tests/test_email.py .                                              [ 50%]
plyer/tests/test_facade.py ..                                            [ 55%]
plyer/tests/test_notification.py ..                                      [ 61%]
plyer/tests/test_screenshot.py ..                                        [ 67%]
plyer/tests/test_storagepath.py ..                                       [ 73%]
plyer/tests/test_utils.py FFFFFFFFF                                      [100%]

=================================== FAILURES ===================================
_______________________ TestUtils.test_deprecated_class ________________________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_class>

    def test_deprecated_class(self):
        '''
        Test printed out warning with @deprecated decorator on a class.
        '''
    
        from plyer.utils import deprecated
    
        @deprecated
        class Class:
            '''
            Dummy deprecated class.
            '''
            def __init__(self, *args, **kwargs):
                self.args = args
                self.kwargs = kwargs
    
        with patch(target='warnings.warn') as stderr:
            args = (1, 2, 3)
            kwargs = dict(x=1, y=2)
    
            cls = Class(*args, **kwargs)
            self.assertIsInstance(cls, Class)
            self.assertEqual(cls.args, args)
            self.assertEqual(cls.kwargs, kwargs)
    
            args, _ = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('Creating an instance', args)
            args = self.cutter('deprecated class Class in', args)
            args = self.cutter(__name__, args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('by test_deprecated_class().\n', args)
    
        args, kwargs = stderr.call_args_list[1]
>       self.assertEqual(args, (
            '''
            Dummy deprecated class.
            ''',
        ))
E       AssertionError: Tuples differ: ('\nDummy deprecated class.\n',) != ('\n            Dummy deprecated class.\n            ',)
E       
E       First differing element 0:
E       '\nDummy deprecated class.\n'
E       '\n            Dummy deprecated class.\n            '
E       
E       - ('\nDummy deprecated class.\n',)
E       + ('\n            Dummy deprecated class.\n            ',)

plyer/tests/test_utils.py:357: AssertionError
__________________ TestUtils.test_deprecated_class_clsmethod ___________________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_class_clsmethod>

    def test_deprecated_class_clsmethod(self):
        '''
        Test printed out warning with @deprecated decorator
        on a class bound method.
        '''
    
        from plyer.utils import deprecated
    
        class Class:
            '''
            Dummy class with deprecated class method.
            '''
            args = None
            kwargs = None
    
            @classmethod
            @deprecated
            def clsmethod(cls):
                '''
                Dummy deprecated class method.
                '''
                return (cls.args, cls.kwargs)
    
        with patch(target='warnings.warn') as stderr:
            self.assertEqual(Class.clsmethod(), (None, None))
    
            args, _ = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('deprecated function clsmethod', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('by test_deprecated_class_clsmethod().\n', args)
    
            args, _ = stderr.call_args_list[1]
>           self.assertEqual(args, (
                '''
                Dummy deprecated class method.
                ''',
            ))
E           AssertionError: Tuples differ: ('\nDummy deprecated class method.\n',) != ('\n                Dummy deprecated class method.\n                ',)
E           
E           First differing element 0:
E           '\nDummy deprecated class method.\n'
E           '\n                Dummy deprecated class method.\n                '
E           
E           - ('\nDummy deprecated class method.\n',)
E           + ('\n                Dummy deprecated class method.\n                ',)

plyer/tests/test_utils.py:315: AssertionError
__________________ TestUtils.test_deprecated_class_inherited ___________________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_class_inherited>

    def test_deprecated_class_inherited(self):
        '''
        Test printed out warning with @deprecated decorator on a class
        which inherits from a deprecated class.
        '''
    
        from plyer.utils import deprecated
    
        @deprecated
        class Class:
            '''
            Dummy deprecated class.
            '''
            def __init__(self, *args, **kwargs):
                self.args = args
                self.kwargs = kwargs
    
        class Inherited(Class):
            '''
            Dummy class inheriting from a dummy deprecated class.
            '''
            def __init__(self, *args, **kwargs):
                super().__init__(*args, **kwargs)
                self.args = args
                self.kwargs = kwargs
    
        with patch(target='warnings.warn') as stderr:
            args = (1, 2, 3)
            kwargs = dict(x=1, y=2)
    
            cls = Inherited(*args, **kwargs)
            self.assertIsInstance(cls, Inherited)
            self.assertEqual(cls.args, args)
            self.assertEqual(cls.kwargs, kwargs)
    
            args, _ = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('Creating an instance', args)
            args = self.cutter('deprecated class Class in', args)
            args = self.cutter(__name__, args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('by test_deprecated_class_inherited().\n', args)
    
        args, kwargs = stderr.call_args_list[1]
>       self.assertEqual(args, (
            '''
            Dummy deprecated class.
            ''',
        ))
E       AssertionError: Tuples differ: ('\nDummy deprecated class.\n',) != ('\n            Dummy deprecated class.\n            ',)
E       
E       First differing element 0:
E       '\nDummy deprecated class.\n'
E       '\n            Dummy deprecated class.\n            '
E       
E       - ('\nDummy deprecated class.\n',)
E       + ('\n            Dummy deprecated class.\n            ',)

plyer/tests/test_utils.py:409: AssertionError
____________________ TestUtils.test_deprecated_class_method ____________________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_class_method>

    def test_deprecated_class_method(self):
        '''
        Test printed out warning with @deprecated decorator
        on a instance bound method.
        '''
    
        from plyer.utils import deprecated
    
        class Class:
            '''
            Dummy class with deprecated method method.
            '''
            def __init__(self, *args, **kwargs):
                self.args = args
                self.kwargs = kwargs
    
            @deprecated
            def method(self):
                '''
                Dummy deprecated method.
                '''
                return (self.args, self.kwargs)
    
        with patch(target='warnings.warn') as stderr:
            args = (1, 2, 3)
            kwargs = dict(x=1, y=2)
    
            cls = Class(*args, **kwargs)
            self.assertEqual(cls.method(), (args, kwargs))
    
            args, kwargs = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('deprecated function method', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('by test_deprecated_class_method().\n', args)
    
            args, kwargs = stderr.call_args_list[1]
>           self.assertEqual(args, (
                '''
                Dummy deprecated method.
                ''',
            ))
E           AssertionError: Tuples differ: ('\nDummy deprecated method.\n',) != ('\n                Dummy deprecated method.\n                ',)
E           
E           First differing element 0:
E           '\nDummy deprecated method.\n'
E           '\n                Dummy deprecated method.\n                '
E           
E           - ('\nDummy deprecated method.\n',)
E           + ('\n                Dummy deprecated method.\n                ',)

plyer/tests/test_utils.py:173: AssertionError
______________ TestUtils.test_deprecated_class_static_argskwargs _______________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_class_static_argskwargs>

    def test_deprecated_class_static_argskwargs(self):
        '''
        Test printed out warning with @deprecated decorator
        on a static method with arguments and keyword argument.
        '''
    
        from plyer.utils import deprecated
    
        class Class:
            '''
            Dummy class with deprecated static method.
            '''
            args = None
            kwargs = None
    
            def __init__(self, *args, **kwargs):
                Class.args = args
                Class.kwargs = kwargs
    
            @staticmethod
            @deprecated
            def static():
                '''
                Dummy deprecated static method.
                '''
                return (Class.args, Class.kwargs)
    
        with patch(target='warnings.warn') as stderr:
            args = (1, 2, 3)
            kwargs = dict(x=1, y=2)
    
            cls = Class(*args, **kwargs)
            self.assertEqual(cls.static(), (args, kwargs))
    
            args, kwargs = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('deprecated function static', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter(
                'by test_deprecated_class_static_argskwargs().\n', args
            )
    
            args, kwargs = stderr.call_args_list[1]
>           self.assertEqual(args, (
                '''
                Dummy deprecated static method.
                ''',
            ))
E           AssertionError: Tuples differ: ('\nDummy deprecated static method.\n',) != ('\n                Dummy deprecated static method.\n                ',)
E           
E           First differing element 0:
E           '\nDummy deprecated static method.\n'
E           '\n                Dummy deprecated static method.\n                '
E           
E           - ('\nDummy deprecated static method.\n',)
E           + ('\n                Dummy deprecated static method.\n                ',)

plyer/tests/test_utils.py:273: AssertionError
_________________ TestUtils.test_deprecated_class_static_none __________________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_class_static_none>

    def test_deprecated_class_static_none(self):
        '''
        Test printed out warning with @deprecated decorator
        on a static method without arguments.
        '''
    
        from plyer.utils import deprecated
    
        class Class:
            '''
            Dummy class with deprecated static method.
            '''
            args = None
            kwargs = None
    
            def __init__(self, *args, **kwargs):
                Class.args = args
                Class.kwargs = kwargs
    
            @staticmethod
            @deprecated
            def static():
                '''
                Dummy deprecated static method.
                '''
                return (Class.args, Class.kwargs)
    
        with patch(target='warnings.warn') as stderr:
            self.assertEqual(Class.static(), (None, None))
    
            args, _ = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('deprecated function static', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter(
                'by test_deprecated_class_static_none().\n', args
            )
    
            args, _ = stderr.call_args_list[1]
>           self.assertEqual(args, (
                '''
                Dummy deprecated static method.
                ''',
            ))
E           AssertionError: Tuples differ: ('\nDummy deprecated static method.\n',) != ('\n                Dummy deprecated static method.\n                ',)
E           
E           First differing element 0:
E           '\nDummy deprecated static method.\n'
E           '\n                Dummy deprecated static method.\n                '
E           
E           - ('\nDummy deprecated static method.\n',)
E           + ('\n                Dummy deprecated static method.\n                ',)

plyer/tests/test_utils.py:221: AssertionError
______________________ TestUtils.test_deprecated_function ______________________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_function>

    def test_deprecated_function(self):
        '''
        Test printed out warning with @deprecated decorator
        on a function without any arguments.
        '''
    
        from plyer.utils import deprecated
    
        @deprecated
        def function():
            '''
            Dummy deprecated function.
            '''
            return 1
    
        with patch(target='warnings.warn') as stderr:
            self.assertEqual(function(), 1)
    
            args, _ = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('deprecated function function', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('by test_deprecated_function().\n', args)
    
        args, _ = stderr.call_args_list[1]
>       self.assertEqual(args, (
            '''
            Dummy deprecated function.
            ''',
        ))
E       AssertionError: Tuples differ: ('\nDummy deprecated function.\n',) != ('\n            Dummy deprecated function.\n            ',)
E       
E       First differing element 0:
E       '\nDummy deprecated function.\n'
E       '\n            Dummy deprecated function.\n            '
E       
E       - ('\nDummy deprecated function.\n',)
E       + ('\n            Dummy deprecated function.\n            ',)

plyer/tests/test_utils.py:59: AssertionError
____________________ TestUtils.test_deprecated_function_arg ____________________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_function_arg>

    def test_deprecated_function_arg(self):
        '''
        Test printed out warning with @deprecated decorator
        on a function with arguments.
        '''
    
        from plyer.utils import deprecated
    
        @deprecated
        def function_with_arg(arg):
            '''
            Dummy deprecated function with arg.
            '''
            return arg
    
        with patch(target='warnings.warn') as stderr:
            self.assertEqual(function_with_arg(1), 1)
    
            args, _ = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('deprecated function function_with_arg', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('by test_deprecated_function_arg().\n', args)
    
        args, _ = stderr.call_args_list[1]
>       self.assertEqual(args, (
            '''
            Dummy deprecated function with arg.
            ''',
        ))
E       AssertionError: Tuples differ: ('\nDummy deprecated function with arg.\n',) != ('\n            Dummy deprecated function with arg.\n            ',)
E       
E       First differing element 0:
E       '\nDummy deprecated function with arg.\n'
E       '\n            Dummy deprecated function with arg.\n            '
E       
E       - ('\nDummy deprecated function with arg.\n',)
E       + ('\n            Dummy deprecated function with arg.\n            ',)
E       ?     ++++++++++++                                     ++++++++++++

plyer/tests/test_utils.py:93: AssertionError
___________________ TestUtils.test_deprecated_function_kwarg ___________________

self = <plyer.tests.test_utils.TestUtils testMethod=test_deprecated_function_kwarg>

    def test_deprecated_function_kwarg(self):
        '''
        Test printed out warning with @deprecated decorator
        on a function with keyword arguments.
        '''
    
        from plyer.utils import deprecated
    
        @deprecated
        def function_with_kwarg(kwarg):
            '''
            Dummy deprecated function with kwarg.
            '''
            return kwarg
    
        with patch(target='warnings.warn') as stderr:
            self.assertEqual(function_with_kwarg(kwarg=1), 1)
    
            args, _ = stderr.call_args_list[0]
            args = args[0]
            args = self.cutter('[WARNING] ', args)
            args = self.cutter('deprecated function function_with_kwarg', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('Called from', args)
            args = self.cutter('test_utils.py', args)
            args = self.cutter('by test_deprecated_function_kwarg().\n', args)
    
        args, _ = stderr.call_args_list[1]
>       self.assertEqual(args, (
            '''
            Dummy deprecated function with kwarg.
            ''',
        ))
E       AssertionError: Tuples differ: ('\nDummy deprecated function with kwarg.\n',) != ('\n            Dummy deprecated function with kwarg.\n            ',)
E       
E       First differing element 0:
E       '\nDummy deprecated function with kwarg.\n'
E       '\n            Dummy deprecated function with kwarg.\n            '
E       
E       - ('\nDummy deprecated function with kwarg.\n',)
E       + ('\n            Dummy deprecated function with kwarg.\n            ',)
E       ?     ++++++++++++                                       ++++++++++++

plyer/tests/test_utils.py:127: AssertionError
=========================== short test summary info ============================
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_class - AssertionError: Tuples differ: ('\nDummy deprecated class.\n',) != ('\n    ...
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_class_clsmethod - AssertionError: Tuples differ: ('\nDummy deprecated class method.\n',) != (...
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_class_inherited - AssertionError: Tuples differ: ('\nDummy deprecated class.\n',) != ('\n    ...
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_class_method - AssertionError: Tuples differ: ('\nDummy deprecated method.\n',) != ('\n   ...
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_class_static_argskwargs - AssertionError: Tuples differ: ('\nDummy deprecated static method.\n',) != ...
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_class_static_none - AssertionError: Tuples differ: ('\nDummy deprecated static method.\n',) != ...
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_function - AssertionError: Tuples differ: ('\nDummy deprecated function.\n',) != ('\n ...
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_function_arg - AssertionError: Tuples differ: ('\nDummy deprecated function with arg.\n',)...
FAILED plyer/tests/test_utils.py::TestUtils::test_deprecated_function_kwarg - AssertionError: Tuples differ: ('\nDummy deprecated function with kwarg.\n'...
================== 9 failed, 25 passed, 3 deselected in 0.12s ==================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@rski

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418869
