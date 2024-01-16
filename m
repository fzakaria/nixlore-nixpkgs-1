From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yubikey-manager-qt: fix build
Date: Tue, 16 Jan 2024 16:52:31 +0000
Message-ID: <280995.r1824167344@nixpkgs.nixlore.dev>
In-Reply-To: <280995@nixpkgs.nixlore.dev>
References: <280995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280995#pullrequestreview-1824167344
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, but it's a little busted. Clicking around with a Yubikey 5C NFC plugged in reveals these errors on the console while running the app.

```
PC/SC not available. Smart card (CCID) protocols will not function.
Unable to list devices for connection
Traceback (most recent call last):
  File "/nix/store/z9c8czmzhr9szzrybpjw7q8f7qc6dj27-python3.11-yubikey-manager-5.2.1/lib/python3.11/site-packages/ykman/device.py", line 291, in list_all_devices
    for dev in _CONNECTION_LIST_MAPPING[connection_type]():
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z9c8czmzhr9szzrybpjw7q8f7qc6dj27-python3.11-yubikey-manager-5.2.1/lib/python3.11/site-packages/ykman/device.py", line 71, in inner
    return f()
           ^^^
  File "/nix/store/z9c8czmzhr9szzrybpjw7q8f7qc6dj27-python3.11-yubikey-manager-5.2.1/lib/python3.11/site-packages/ykman/device.py", line 89, in list_ccid_devices
    return _list_ccid_devices()
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z9c8czmzhr9szzrybpjw7q8f7qc6dj27-python3.11-yubikey-manager-5.2.1/lib/python3.11/site-packages/ykman/pcsc/__init__.py", line 169, in list_devices
    for reader in list_readers():
                  ^^^^^^^^^^^^^^
  File "/nix/store/z9c8czmzhr9szzrybpjw7q8f7qc6dj27-python3.11-yubikey-manager-5.2.1/lib/python3.11/site-packages/ykman/pcsc/__init__.py", line 157, in list_readers
    return System.readers()
           ^^^^^^^^^^^^^^^^
  File "/nix/store/inmmcar8vffn1cr9axldgm87p5jflz19-python3.11-pyscard-2.0.7/lib/python3.11/site-packages/smartcard/System.py", line 41, in readers
    return smartcard.reader.ReaderFactory.ReaderFactory.readers(groups)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/inmmcar8vffn1cr9axldgm87p5jflz19-python3.11-pyscard-2.0.7/lib/python3.11/site-packages/smartcard/reader/ReaderFactory.py", line 58, in readers
    zreaders += fm(groups)
                ^^^^^^^^^^
  File "/nix/store/inmmcar8vffn1cr9axldgm87p5jflz19-python3.11-pyscard-2.0.7/lib/python3.11/site-packages/smartcard/pcsc/PCSCReader.py", line 111, in readers
    hcontext = PCSCContext().getContext()
               ^^^^^^^^^^^^^
  File "/nix/store/inmmcar8vffn1cr9axldgm87p5jflz19-python3.11-pyscard-2.0.7/lib/python3.11/site-packages/smartcard/pcsc/PCSCContext.py", line 56, in __init__
    self.renewContext()
  File "/nix/store/inmmcar8vffn1cr9axldgm87p5jflz19-python3.11-pyscard-2.0.7/lib/python3.11/site-packages/smartcard/pcsc/PCSCContext.py", line 70, in renewContext
    PCSCContext.instance = PCSCContext.__PCSCContextSingleton()
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/inmmcar8vffn1cr9axldgm87p5jflz19-python3.11-pyscard-2.0.7/lib/python3.11/site-packages/smartcard/pcsc/PCSCContext.py", line 40, in __init__
    raise EstablishContextException(hresult)
smartcard.pcsc.PCSCExceptions.EstablishContextException: Failed to establish context: Service not available. (0x8010001D)
Failed to open device
Traceback (most recent call last):
  File "qrc:///py/yubikey.py", line 78, in wrapped
    return f(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^
  File "qrc:///py/yubikey.py", line 300, in refresh_piv
    with self._open_device([SmartCardConnection]) as conn:
TypeError: 'NoneType' object does not support the context manager protocol
```

Now, it used to be much more broken: `nix-build -A yubikey-manager-qt` failed in with `AttributeError: module 'OpenSSL.crypto' has no attribute 'load_pkcs12'`.
