From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] chromium: libgbm -> mesa
Date: Fri, 06 Dec 2024 08:39:33 +0000
Message-ID: <362338.c2522519562@nixpkgs.nixlore.dev>
In-Reply-To: <362338@nixpkgs.nixlore.dev>
References: <362338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362338#issuecomment-2522519562
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. Here are the last 50 lines, it's just shebang patches before that. Note I built with strictDepsByDefault = true.
```
node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/cga0q6z1d6qg0jjcxx5xz1s0697455py-nodejs-20.18.1/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cga0q6z1d6qg0jjcxx5xz1s0697455py-nodejs-20.18.1/bin/node"
node_modules/svgo/bin/svgo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cga0q6z1d6qg0jjcxx5xz1s0697455py-nodejs-20.18.1/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
~/src
Finished npmConfigHook
patchPhase completed in 2 minutes 18 seconds
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/farmhash/src/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/sqlite/src/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/dawn/third_party/dxc/autoconf/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/farmhash/src/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/sqlite/src/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Step 3: Applying local patches...
patching file index.d.ts
patching file src/htmlminifier.js
patching file node_modules/lit-html/lit-html.js
patching file node_modules/@types/chai/index.d.ts
patching file node_modules/typescript/lib/lib.dom.d.ts
Hunk #1 succeeded at 12522 (offset 214 lines).
Hunk #2 succeeded at 14526 (offset 249 lines).
ERROR at //build/config/linux/dri/BUILD.gn:11:20: Script returned non-zero exit code.
  dri_driver_dir = exec_script(pkg_config_script,
                   ^----------
Current dir: /build/src/out/Release/
Command: python3 /build/src/build/config/linux/pkg-config.py -p /nix/store/h5in7jan37g9c6kx4mzvaf48b4mby4zn-pkg-config-wrapper-0.29.2/bin/pkg-config --dridriverdir dri
Returned 1 and printed out:

Error from pkg-config.

stderr:

Package dri was not found in the pkg-config search path.
Perhaps you should add the directory containing `dri.pc'
to the PKG_CONFIG_PATH environment variable
No package 'dri' found

See //content/gpu/BUILD.gn:132:18: which caused the file to be included.
    configs += [ "//build/config/linux/dri" ]
                 ^-------------------------
```
