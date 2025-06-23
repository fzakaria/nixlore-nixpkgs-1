From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netbox_4_3: init at 4.3.2
Date: Mon, 23 Jun 2025 11:21:30 +0000
Message-ID: <414367.r2949638288@nixpkgs.nixlore.dev>
In-Reply-To: <414367@nixpkgs.nixlore.dev>
References: <414367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414367#pullrequestreview-2949638288
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Can you mark NetBox 4.2 as EOL? Same as here: https://github.com/NixOS/nixpkgs/blob/7a2c2ffb6b059f4800aca8d97b846103808fb635/pkgs/by-name/ne/netbox_4_1/package.nix#L130-L132

Some plugins fail to build, I think because of a wrong `disabled` attribute. You should be able to replace it like so:
``` diff
-  disabled = pythonAtLeast "3.13";
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
```
After that, I think this PR just needs a rebase to fix the merge conflict.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414367`
Commit: `10237aa70c98f09f66d3bd9dc23fe6bf413a4fc4`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_1

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 10 packages failed to build:

- python312Packages.netbox-attachments
- python312Packages.netbox-attachments.dist
- python312Packages.netbox-contract
- python312Packages.netbox-contract.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist

  :white_check_mark: 39 packages built:

- netbox (netbox_4_3)
- netbox_4_2
- nixpkgs-manual
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist

---

Error logs: `x86_64-linux`

python312Packages.netbox-attachments
<pre>@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: netbox_attachments
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/ncc1nxg8hixwkvvf75dzpdz2vgvaag2m-python3.12-netbox-attachments-7.2.0/lib/python3.12/site-packages/netbox_attachments/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/prhfcmf1nn58xs152fwcxkxs6biv5pgc-netbox-4.3.2/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'</pre>

python312Packages.netbox-contract
<pre>Check whether the following modules can be imported: netbox_contract
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/gxahcxhzwipwaf136g2zb9vqsxhdp5zz-python3.12-netbox-contract-2.3.2/lib/python3.12/site-packages/netbox_contract/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/prhfcmf1nn58xs152fwcxkxs6biv5pgc-netbox-4.3.2/opt/netbox/netbox/netbox/plugins/__init__.py", line 11, in <module>
    from netbox.search import register_search
  File "/nix/store/prhfcmf1nn58xs152fwcxkxs6biv5pgc-netbox-4.3.2/opt/netbox/netbox/netbox/search/__init__.py", line 6, in <module>
    from netaddr import IPAddress, IPNetwork
ModuleNotFoundError: No module named 'netaddr'</pre>

python312Packages.netbox-floorplan-plugin
<pre>@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: netbox_floorplan
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/zc5pgk39lz5d14a0wfvw72vj9w1201l2-python3.12-netbox-floorplan-plugin-0.6.0/lib/python3.12/site-packages/netbox_floorplan/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/prhfcmf1nn58xs152fwcxkxs6biv5pgc-netbox-4.3.2/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'</pre>

python312Packages.netbox-napalm-plugin
<pre>@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: netbox_napalm_plugin
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/4cjs4c8p9jrax036q1mgkd0hzzdfz949-python3.12-netbox-napalm-plugin-0.3.1/lib/python3.12/site-packages/netbox_napalm_plugin/__init__.py", line 8, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/prhfcmf1nn58xs152fwcxkxs6biv5pgc-netbox-4.3.2/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'</pre>

python312Packages.netbox-topology-views
<pre>@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: netbox_topology_views
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/lqglh0z7viwgfqpf0jvkf468wvr7a8yi-python3.12-netbox-topology-views-4.2.1/lib/python3.12/site-packages/netbox_topology_views/__init__.py", line 1, in <module>
    from netbox.plugins import PluginConfig
  File "/nix/store/prhfcmf1nn58xs152fwcxkxs6biv5pgc-netbox-4.3.2/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
    from django.apps import AppConfig
ModuleNotFoundError: No module named 'django'</pre>
