From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Thu, 18 Jan 2024 20:30:54 +0000
Message-ID: <281858.c1899160849@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899160849
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS tests are hanging, but that's unlikely to be caused by this change alone (formatting library upgrade).

Hanging at:
```
monA # set pool 2 size to 2
(finished: must succeed: ceph osd pool set single-node-other-test size 2, in 1.02 seconds)
monA: waiting for success: ceph -s | grep 'HEALTH_OK'
```
Further up in the output, a couple `ceph-mgr` Python stack traces (not sure if relevant for this error):
```
monA # [   34.993567] ceph-mgr[1090]:   File "/nix/store/0szj6m127spn9mrrxmxkja5z1cvypilv-ceph-18.2.0-lib/lib/ceph/mgr/restful/__init__.py", line 1, in <module>
monA # [   34.994444] ceph-mgr[1090]:     from .module import Module
monA # [   34.994804] ceph-mgr[1090]:   File "/nix/store/0szj6m127spn9mrrxmxkja5z1cvypilv-ceph-18.2.0-lib/lib/ceph/mgr/restful/module.py", line 21, in <module>
monA # [   34.995599] ceph-mgr[1090]:     from OpenSSL import crypto
monA # [   34.995974] ceph-mgr[1090]:   File "/nix/store/5fz9vxyx7psy54265w00wr0bsk5dvzw5-python3-3.10.13-env/lib/python3.10/site-packages/OpenSSL/__init__.py", line 8, in <module>
monA # [   34.997171] ceph-mgr[1090]:     from OpenSSL import SSL, crypto
monA # [   34.997549] ceph-mgr[1090]:   File "/nix/store/5fz9vxyx7psy54265w00wr0bsk5dvzw5-python3-3.10.13-env/lib/python3.10/site-packages/OpenSSL/SSL.py", line 10, in <module>
monA # [   34.998506] ceph-mgr[1090]:     from OpenSSL._util import (
monA # [   35.000145] ceph-mgr[1090]:   File "/nix/store/5fz9vxyx7psy54265w00wr0bsk5dvzw5-python3-3.10.13-env/lib/python3.10/site-packages/OpenSSL/_util.py", line 6, in <module>
monA # [   35.000984] ceph-mgr[1090]:     from cryptography.hazmat.bindings.openssl.binding import Binding
monA # [   35.001547] ceph-mgr[1090]:   File "/nix/store/5fz9vxyx7psy54265w00wr0bsk5dvzw5-python3-3.10.13-env/lib/python3.10/site-packages/cryptography/hazmat/bindings/openssl/binding.py", line 15, in <module>
monA # [   35.002552] ceph-mgr[1090]:     from cryptography.exceptions import InternalError
monA # [   35.003054] ceph-mgr[1090]:   File "/nix/store/5fz9vxyx7psy54265w00wr0bsk5dvzw5-python3-3.10.13-env/lib/python3.10/site-packages/cryptography/exceptions.py", line 9, in <module>
monA # [   35.003929] ceph-mgr[1090]:     from cryptography.hazmat.bindings._rust import exceptions as rust_exceptions
monA # [   35.004526] ceph-mgr[1090]: ImportError: PyO3 modules may only be initialized once per interpreter process
monA # [   35.005155] ceph-mgr[1090]: 2024-01-18T20:22:50.998+0000 7f27426ba9c0 -1 mgr[py] Class not found in module 'restful'
monA # [   35.005772] ceph-mgr[1090]: 2024-01-18T20:22:50.998+0000 7f27426ba9c0 -1 mgr[py] Error loading module 'restful': (2) No such file or directory
monA # [   35.006543] ceph-mgr[1090]: 2024-01-18T20:22:50.998+0000 7f27426ba9c0 -1 log_channel(cluster) log [ERR] : Failed to load ceph-mgr modules: k8sevents, dashboard, cephadm, restful
```
