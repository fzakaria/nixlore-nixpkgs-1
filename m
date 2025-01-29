From: "lpchaim" <lpchaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-mss
Date: Wed, 29 Jan 2025 01:12:37 +0000
Message-ID: <371443.c2620377341@nixpkgs.nixlore.dev>
In-Reply-To: <371443@nixpkgs.nixlore.dev>
References: <371443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371443#issuecomment-2620377341
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fail for good reason, as forcing the derivation to ignore tests with
```nix
  prePatch = ''
    rm -rf src/tests/*
  '';
```
fails with the following error upon trying to run the resulting binary
```
❯ ./result/bin/mss 
Traceback (most recent call last):
  File "/nix/store/q3alnwwa5apk0vwrzdmkqmihj9r6xlpk-python3.12-mss-10.0.0/bin/.mss-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/q3alnwwa5apk0vwrzdmkqmihj9r6xlpk-python3.12-mss-10.0.0/lib/python3.12/site-packages/mss/__main__.py", line 72, in main
    for file_name in sct.save(**kwargs):
                     ^^^^^^^^^^^^^^^^^^
  File "/nix/store/q3alnwwa5apk0vwrzdmkqmihj9r6xlpk-python3.12-mss-10.0.0/lib/python3.12/site-packages/mss/base.py", line 175, in save
    sct = self.grab(monitor)
          ^^^^^^^^^^^^^^^^^^
  File "/nix/store/q3alnwwa5apk0vwrzdmkqmihj9r6xlpk-python3.12-mss-10.0.0/lib/python3.12/site-packages/mss/base.py", line 101, in grab
    screenshot = self._grab_impl(monitor)
                 ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/q3alnwwa5apk0vwrzdmkqmihj9r6xlpk-python3.12-mss-10.0.0/lib/python3.12/site-packages/mss/linux.py", line 428, in _grab_impl
    ximage = self.xlib.XGetImage(
             ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/q3alnwwa5apk0vwrzdmkqmihj9r6xlpk-python3.12-mss-10.0.0/lib/python3.12/site-packages/mss/linux.py", line 230, in _validate
    raise ScreenShotError(msg, details=details)
mss.exception.ScreenShotError: XGetImage() failed
```
The error leads to [this open upstream issue](https://github.com/BoboTiG/python-mss/issues/155) about missing Wayland support, which matches my test environment. I'm not sure if this is even fixable without it being fixed upstream by the looks of it.
