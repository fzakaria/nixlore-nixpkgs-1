From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.15.8 -> 1.16-RC1
Date: Sun, 02 Mar 2025 15:45:36 +0000
Message-ID: <383090.c2692788700@nixpkgs.nixlore.dev>
In-Reply-To: <383090@nixpkgs.nixlore.dev>
References: <383090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383090#issuecomment-2692788700
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke the rss reader as it now fails to load `download-manager` plugin as:
```
$ liferea

** (net.sourceforge.liferea:3806352): WARNING **: 15:44:45.941: Error importing plugin 'download-manager':
Traceback (most recent call last):
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/x0b6m4zppk4l6w0ygv953nsn3s5ycrfi-liferea-1.16-RC1/lib/liferea/plugins/download-manager.py", line 21, in <module>
    import requests
ModuleNotFoundError: No module named 'requests'

(net.sourceforge.liferea:3806352): libpeas-WARNING **: 15:44:45.941: Error loading plugin 'download-manager'
```
