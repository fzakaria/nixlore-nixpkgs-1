From: "miraz12" <miraz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-satellite service fails to start
Date: Mon, 23 Sep 2024 09:21:49 +0000
Message-ID: <343921.c2367659532@nixpkgs.nixlore.dev>
In-Reply-To: <343921@nixpkgs.nixlore.dev>
References: <343921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343921#issuecomment-2367659532
X-GitHub-Login: miraz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure thing!

wyoming-satellite.service:
```
```ini
ExecStart=/nix/store/0z389qiacin2ar52dha11fdq9127n6vi-unit-script-wyoming-satellite-start/bin/wyoming-satellite-start
```

wyoming-satellite-start:
```bash
#!/nix/store/rmbznwsk8pznvd5fwf5sllla0k409wa1-bash-5.2p32/bin/bash
set -e
export XDG_RUNTIME_DIR=/run/user/$UID
'/nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin/wyoming-satellite' '--uri' 'tcp://0.0.0.0:10700' '--name' 'Living-room' '--mic-command' 'arecord -r 16000 -c 1 -f S16_LE -t raw' '--mic-auto-gain' '5' '--mic-noise-suppression' '2' '--snd-command' 'aplay -r 22050 -c 1 -f S16_LE -t raw'

```
wyoming-satellite:
```bash
#! /nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin'':'/':'}
PATH='/nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin'':'/':'}
PATH='/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/h8x240qrr70l1ijilah09wk1c1a7manz-wyoming-satellite-1.2.0/bin/.wyoming-satellite-wrapped"  "$@" 

```
.wyoming-satellite-wrapper:
```python
#!/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
# -*- coding: utf-8 -*-
import sys;import site;import functools;sys.argv[0] = '/nix/store/pdbrj0j34g9v9a8ldp3ff05fsx256nsh-wyoming-satellite-1.2.0/bin/wyoming-satellite';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/pdbrj0j34g9v9a8ldp3ff05fsx256nsh-wyoming-satellite-1.2.0/lib/python3.12/site-packages','/nix/store/x8f1kjmiqchgjgb7y3bqdv5v91739a73-python3.12-pyring-buffer-1.0.0/lib/python3.12/site-packages','/nix/store/5hdmy5m19ipg4nkvp4wn8vkcal3rp65h-python3.12-wyoming-1.5.4/lib/python3.12/site-packages','/nix/store/m6dff33fbs89718rvp1lyiv7brhjqpnz-python3.12-zeroconf-0.133.0/lib/python3.12/site-packages','/nix/store/c9dlc971dzbd7n1m0xpjgbivaj9wkh2y-python3.12-ifaddr-0.2.0/lib/python3.12/site-packages','/nix/store/1zqq5dlb2d6z3l4d7yfpi5bdyxnqpy8n-python3.12-webrtc-noise-gain-1.2.4/lib/python3.12/site-packages','/nix/store/kzwfg91i9lqr5739swhzvwd6xkx385k1-python3.12-pysilero-vad-2.0.0/lib/python3.12/site-packages','/nix/store/fvxlmgcjanv8j0qxzxxgxigq1344zn39-python3.12-numpy-1.26.4/lib/python3.12/site-packages','/nix/store/80wsx8msqh3jv1p70jrpjbdlh1a7pv2s-python3.12-onnxruntime-1.18.1/lib/python3.12/site-packages','/nix/store/5b1xm6jh9hvy3zzvmfskmb3qb2q56vli-python3.12-coloredlogs-15.0.1/lib/python3.12/site-packages','/nix/store/dl1xvp74i1rbd8m869a1vjai1c54yci1-python3.12-humanfriendly-10.0/lib/python3.12/site-packages','/nix/store/zxl97260xfw4pd13jrnkaghkalbin3y5-python3.12-packaging-24.1/lib/python3.12/site-packages'], site._init_pathinfo());
import re
import sys
from wyoming_satellite import __main__
if __name__ == "__main__":
    sys.argv[0] = re.sub(r"(-script\.pyw|\.exe)?$", "", sys.argv[0])
    sys.exit(__main__.run())
```
