From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-plugin-prometheus-sd: init at 1.1.1
Date: Mon, 29 Apr 2024 16:33:16 +0000
Message-ID: <307786.c2083179463@nixpkgs.nixlore.dev>
In-Reply-To: <307786@nixpkgs.nixlore.dev>
References: <307786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307786#issuecomment-2083179463
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 307786` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist

  2 packages built:

- python311Packages.netbox-plugin-prometheus-sd
- python311Packages.netbox-plugin-prometheus-sd.dist

I have no idea why this fails when using python312
```
netbox-plugin-prometheus-sd> Traceback (most recent call last):
netbox-plugin-prometheus-sd>   File "<string>", line 1, in <module>
netbox-plugin-prometheus-sd>   File "<string>", line 1, in <lambda>
netbox-plugin-prometheus-sd>   File "/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/lib/python3.12/importlib/__init__.py", line 90, in import_module
netbox-plugin-prometheus-sd>     return _bootstrap._gcd_import(name[level:], package, level)
netbox-plugin-prometheus-sd>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
netbox-plugin-prometheus-sd>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
netbox-plugin-prometheus-sd>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
netbox-plugin-prometheus-sd>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
netbox-plugin-prometheus-sd>   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
netbox-plugin-prometheus-sd>   File "<frozen importlib._bootstrap_external>", line 995, in exec_module
netbox-plugin-prometheus-sd>   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
netbox-plugin-prometheus-sd>   File "/nix/store/p6kv6jhxzzh8j493r5n45aaz0g88r8r4-python3.12-netbox-plugin-prometheus-sd-0.8.0/lib/python3.12/site-packages/netbox_prometheus_sd/__init__.py", line 1, in <module>
netbox-plugin-prometheus-sd>     from extras.plugins import PluginConfig
netbox-plugin-prometheus-sd>   File "/nix/store/2907a2xzwa8y6hicmyyns91rbkm8v49g-netbox-3.7.4/opt/netbox/netbox/extras/plugins/__init__.py", line 1, in <module>
netbox-plugin-prometheus-sd>     from .navigation import *
netbox-plugin-prometheus-sd>   File "/nix/store/2907a2xzwa8y6hicmyyns91rbkm8v49g-netbox-3.7.4/opt/netbox/netbox/extras/plugins/navigation.py", line 3, in <module>
netbox-plugin-prometheus-sd>     from netbox.plugins.navigation import *
netbox-plugin-prometheus-sd>   File "/nix/store/2907a2xzwa8y6hicmyyns91rbkm8v49g-netbox-3.7.4/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
netbox-plugin-prometheus-sd>     from django.apps import AppConfig
netbox-plugin-prometheus-sd> ModuleNotFoundError: No module named 'django'
```
