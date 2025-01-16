From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-interface-synchronization: init at 4.1.4
Date: Thu, 16 Jan 2025 17:30:25 +0000
Message-ID: <374138.rc1918940173@nixpkgs.nixlore.dev>
In-Reply-To: <374138.rc1917365003@nixpkgs.nixlore.dev>
References: <374138@nixpkgs.nixlore.dev> <374138.rc1917365003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374138#discussion_r1918940173
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix b/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "netbox-interface-synchronization";
> +    rev = version;
> +    hash = "sha256-ikorJa5kCaVfxXsr8PSzuBME3PUc+UM+VDcq82WtDVs=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeCheckInputs = [ netbox ];

```
error: builder for '/nix/store/9aqy2nvcjak6mzr6kz5iljxgiw5qmsv5-python3.12-netbox-interface-synchronization-4.1.4.drv' failed with exit code 1;
       last 25 log lines:
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: netbox_interface_synchronization
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/importlib/__init__.py", line 90, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 995, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/3jd88hzkaqb81080m4s621bpzr0df484-python3.12-netbox-interface-synchronization-4.1.4/lib/python3.12/site-packages/netbox_interface_synchronization/__init__.py", line 1, in <module>
       >     from netbox.plugins import PluginConfig
       >   File "/nix/store/s8mzdsbfa68csj0zn41q6pp5d70dkdx6-netbox-4.1.3/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
       >     from django.apps import AppConfig
       > ModuleNotFoundError: No module named 'django'
       For full logs, run 'nix log /nix/store/9aqy2nvcjak6mzr6kz5iljxgiw5qmsv5-python3.12-netbox-interface-synchronization-4.1.4.drv'.
```
