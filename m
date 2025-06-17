From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mapserver: fix python package install
Date: Tue, 17 Jun 2025 10:04:34 +0000
Message-ID: <417158.c2979751267@nixpkgs.nixlore.dev>
In-Reply-To: <417158@nixpkgs.nixlore.dev>
References: <417158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417158#issuecomment-2979751267
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin test is failing
```
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/s6j4hl9cmbz97q30yv1d54nq7f3gfcdk-mapserver-8.4.0/lib/python3.12/site-packages/mapscript/__init__.py", line 32, in <module>
       >     from .mapscript import *  # NOQA
       >     ^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/s6j4hl9cmbz97q30yv1d54nq7f3gfcdk-mapserver-8.4.0/lib/python3.12/site-packages/mapscript/mapscript.py", line 10, in <module>
       >     from . import _mapscript
       > ImportError: dlopen(/nix/store/s6j4hl9cmbz97q30yv1d54nq7f3gfcdk-mapserver-8.4.0/lib/python3.12/site-packages/mapscript/_mapscript.so, 0x0002): Library not loaded: @rpath/libmapserver.2.dylib
       >   Referenced from: <C8007FEE-7CE4-317F-B819-DEA4306C6B5F> /nix/store/s6j4hl9cmbz97q30yv1d54nq7f3gfcdk-mapserver-8.4.0/lib/python3.12/site-packages/mapscript/_mapscript.so
       >   Reason: tried: '/usr/local/lib/libmapserver.2.dylib' (no such file), '/usr/lib/libmapserver.2.dylib' (no such file, not in dyld cache)
       For full logs, run 'nix log /nix/store/0n03m0m2f1rqjbs29z0bcig8445m4sgi-mapserver-8.4.0.drv'.
```
