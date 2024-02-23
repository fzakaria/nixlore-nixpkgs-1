From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.34.3 -> 3.36.0
Date: Fri, 23 Feb 2024 20:59:08 +0000
Message-ID: <290935.c1961981385@nixpkgs.nixlore.dev>
In-Reply-To: <290935@nixpkgs.nixlore.dev>
References: <290935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290935#issuecomment-1961981385
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see bunch of deprecation warnings like this in Python console:

```
2024-02-23T21:54:07     WARNING    warning:/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/core/ProcessingConfig.py:37: DeprecationWarning: sipPyTypeDict() is deprecated, the extension module should use sipPyTypeDictRef() instead
              class SettingsWatcher(QObject):
             
             traceback: File "", line 1, in 
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 446, in startPlugin
              if not _startPlugin(packageName):
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 426, in _startPlugin
              plugins[packageName] = package.classFactory(iface)
              File "/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins/QuickOSM/__init__.py", line 11, in classFactory
              from QuickOSM.quick_osm import QuickOSMPlugin
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins/QuickOSM/quick_osm.py", line 41, in 
              from QuickOSM.quick_osm_processing.provider import Provider
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins/QuickOSM/quick_osm_processing/provider.py", line 7, in 
              from QuickOSM.quick_osm_processing.advanced.build_query import (
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins/QuickOSM/quick_osm_processing/advanced/build_query.py", line 9, in 
              from processing.algs.qgis.QgisAlgorithm import QgisAlgorithm
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1126, in _find_and_load_unlocked
              File "", line 241, in _call_with_frames_removed
              File "", line 1176, in _find_and_load
              File "", line 1126, in _find_and_load_unlocked
              File "", line 241, in _call_with_frames_removed
              File "", line 1176, in _find_and_load
              File "", line 1126, in _find_and_load_unlocked
              File "", line 241, in _call_with_frames_removed
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/__init__.py", line 22, in 
              from processing.tools.dataobjects import * # NOQA
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/tools/dataobjects.py", line 41, in 
              from processing.core.ProcessingConfig import ProcessingConfig
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/core/ProcessingConfig.py", line 37, in 
              class SettingsWatcher(QObject):
             
2024-02-23T21:54:07     WARNING    warning:/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/gui/MessageDialog.py:38: DeprecationWarning: sipPyTypeDict() is deprecated, the extension module should use sipPyTypeDictRef() instead
              class MessageDialog(BASE, WIDGET):
             
             traceback: File "", line 1, in 
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 446, in startPlugin
              if not _startPlugin(packageName):
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 426, in _startPlugin
              plugins[packageName] = package.classFactory(iface)
              File "/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins/QuickOSM/__init__.py", line 11, in classFactory
              from QuickOSM.quick_osm import QuickOSMPlugin
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins/QuickOSM/quick_osm.py", line 41, in 
              from QuickOSM.quick_osm_processing.provider import Provider
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins/QuickOSM/quick_osm_processing/provider.py", line 7, in 
              from QuickOSM.quick_osm_processing.advanced.build_query import (
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins/QuickOSM/quick_osm_processing/advanced/build_query.py", line 9, in 
              from processing.algs.qgis.QgisAlgorithm import QgisAlgorithm
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1126, in _find_and_load_unlocked
              File "", line 241, in _call_with_frames_removed
              File "", line 1176, in _find_and_load
              File "", line 1126, in _find_and_load_unlocked
              File "", line 241, in _call_with_frames_removed
              File "", line 1176, in _find_and_load
              File "", line 1126, in _find_and_load_unlocked
              File "", line 241, in _call_with_frames_removed
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/__init__.py", line 24, in 
              from processing.tools.general import * # NOQA
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/tools/general.py", line 31, in 
              from processing.core.Processing import Processing
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/core/Processing.py", line 48, in 
              from processing.gui.MessageBarProgress import MessageBarProgress
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/gui/MessageBarProgress.py", line 26, in 
              from processing.gui.MessageDialog import MessageDialog
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/gui/MessageDialog.py", line 38, in 
              class MessageDialog(BASE, WIDGET):

2024-02-24T11:55:30     WARNING    warning:/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/gui/DirectorySelectorDialog.py:37: DeprecationWarning: sipPyTypeDict() is deprecated, the extension module should use sipPyTypeDictRef() instead
              class DirectorySelectorDialog(BASE, WIDGET):
             
             traceback: File "", line 1, in 
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 446, in startPlugin
              if not _startPlugin(packageName):
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 426, in _startPlugin
              plugins[packageName] = package.classFactory(iface)
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/__init__.py", line 48, in classFactory
              from processing.ProcessingPlugin import ProcessingPlugin
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/ProcessingPlugin.py", line 65, in 
              from processing.gui.ConfigDialog import ConfigOptionsPage
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/gui/ConfigDialog.py", line 54, in 
              from processing.gui.DirectorySelectorDialog import DirectorySelectorDialog
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/qgis/utils.py", line 923, in _import
              mod = _builtin_import(name, globals, locals, fromlist, level)
              File "", line 1176, in _find_and_load
              File "", line 1147, in _find_and_load_unlocked
              File "", line 690, in _load_unlocked
              File "", line 940, in exec_module
              File "", line 241, in _call_with_frames_removed
              File "/nix/store/garzj8a8q97c3b3z1ag4s22w9rczrrfi-qgis-unwrapped-3.36.0/share/qgis/python/plugins/processing/gui/DirectorySelectorDialog.py", line 37, in 
              class DirectorySelectorDialog(BASE, WIDGET):      
```
