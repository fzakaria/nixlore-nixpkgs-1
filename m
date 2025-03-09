From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sun, 09 Mar 2025 15:45:12 +0000
Message-ID: <385356.c2708924000@nixpkgs.nixlore.dev>
In-Reply-To: <385356@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#issuecomment-2708924000
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `PYTHONVERBOSE=x` gives some hints, this is where it crashes:
```logs
# code object from '/nix/store/sgyp28j2vjyymw3jkjbx96i56iq8x7jy-vpn-slice-0.16.1/lib/python3.12/site-packages/vpn_slice/__pycache__/provider.cpython-312.pyc'
import 'vpn_slice.provider' # <_frozen_importlib_external.SourceFileLoader object at 0x1075b0bf0>
import 'vpn_slice.dnspython' # <_frozen_importlib_external.SourceFileLoader object at 0x10496a8a0>
No module named 'distutils'
```
