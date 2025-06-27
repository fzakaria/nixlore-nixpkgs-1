From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] python312Packages.netbox-*: fix
Date: Fri, 27 Jun 2025 21:41:59 +0000
Message-ID: <420639.c3014408274@nixpkgs.nixlore.dev>
In-Reply-To: <420639@nixpkgs.nixlore.dev>
References: <420639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420639#issuecomment-3014408274
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm encountering some errors on the stable branch that can be resolved by adding support for Python 3.13. For two of the plugins (topology and floorplan), this works with the changes in this PR and by removing `disabled = pythonAtLeast "3.13";`, which I'll address in a separate PR.~~ - oversaw an override, this is actually related to unstable, not stable.

I haven't been able to figure out why the netbox-napalm-plugin doesn't work yet, I created an issue: https://github.com/NixOS/nixpkgs/issues/420640.

Build Logs:

netbox-floorplan-plugin
error: netbox-floorplan-plugin-0.6.0 not supported for interpreter python3.13

Check whether the following modules can be imported: netbox_floorplan
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/xhq29h77qh5rhiwgcbirq1vy8j432qpr-python3-3.13.2/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/161hdfx3h991w3h07lg7nfq51n0zgc4c-python3.13-netbox-floorplan-plugin-0.6.0/lib/python3.13/site-packages/netbox_floorplan/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/nssis4cs9qh3jyv6cc5d2fcz42lcvyfh-netbox-4.2.6/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'

netbox-topology-views
error: netbox-topology-views-4.2.1 not supported for interpreter python3.13

Check whether the following modules can be imported: netbox_topology_views
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/xhq29h77qh5rhiwgcbirq1vy8j432qpr-python3-3.13.2/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/z7xaprwbzbiak5hm1bmfkbzinh15rkii-python3.13-netbox-topology-views-4.2.1/lib/python3.13/site-packages/netbox_topology_views/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/nssis4cs9qh3jyv6cc5d2fcz42lcvyfh-netbox-4.2.6/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'

netbox-napalm-plugin
error: netbox-napalm-plugin-0.3.1 not supported for interpreter python3.13

error: future-1.0.0 not supported for interpreter python3.13
