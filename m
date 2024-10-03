From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs_22
Date: Thu, 03 Oct 2024 20:49:37 +0000
Message-ID: <346243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346243
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on `staging-next`:
```
Failed to build addon in /build/node-v22.8.0/test/js-native-api/3_callbacks:
Traceback (most recent call last):
  File "/build/node-v22.8.0/deps/npm/node_modules/node-gyp/gyp/gyp_main.py", line 45, in <module>
    sys.exit(gyp.script_main())
             ^^^^^^^^^^^^^^^^^
  File "/build/node-v22.8.0/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 688, in script_main
    return main(sys.argv[1:])
           ^^^^^^^^^^^^^^^^^^
  File "/build/node-v22.8.0/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 680, in main
    return gyp_main(args)
           ^^^^^^^^^^^^^^
  File "/build/node-v22.8.0/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 647, in gyp_main
    [generator, flat_list, targets, data] = Load(
                                            ^^^^^
  File "/build/node-v22.8.0/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 103, in Load
    generator = __import__(generator_name, globals(), locals(), generator_name)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/node-v22.8.0/deps/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py", line 220, in <module>
    """ % {'python': sys.executable}  # noqa: E501
                     ^^^
NameError: name 'sys' is not defined. Did you forget to import 'sys'?
```
Full log: https://hydra.nixos.org/build/274032408/nixlog/5

cc @aduh95

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346243
