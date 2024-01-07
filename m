From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 24.4 -> 25.3
Date: Sun, 07 Jan 2024 13:32:16 +0000
Message-ID: <264902.c1880061279@nixpkgs.nixlore.dev>
In-Reply-To: <264902@nixpkgs.nixlore.dev>
References: <264902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264902#issuecomment-1880061279
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the `upb` backend is not available.
It is now supposed to be the default backend (see [here](https://github.com/protocolbuffers/protobuf/blob/main/python/README.md#implementation-backends)).

I tried to run the following code in the `preCheck` phase of the protobuf python package derivation:
```
$ python
Python 3.10.9 (main, Dec  7 2022, 13:47:07) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from google.protobuf.internal import api_implementation
>>> print(api_implementation.Type())
```

and got
```
/build/source/python/google/protobuf/internal/api_implementation.py:98: UserWarning: Selected implementation upb is not available. Falling back to the python implementation.
warnings.warn('Selected implementation upb is not available. '
python
```

Maybe we should do extra steps to explicitly install the `upb` backend which is living [here](https://github.com/protocolbuffers/protobuf/tree/main/upb).
