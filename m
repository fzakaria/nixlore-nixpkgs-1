From: "maddiemort" <maddiemort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Thu, 19 Oct 2023 10:50:53 +0000
Message-ID: <261820.c1770559651@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1770559651
X-GitHub-Login: maddiemort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the really quick reply! I applied an overlay containing the following:

```nix
  nodejs = prev.nodejs.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      chmod +x ./gyp-mac-tool
      patchShebangs ./gyp-mac-tool
    '';
  });
```

Unfortunately, I receive the following error...

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/yjm67hjq80rw9hpxxi7hxjz34shibj64-node-v18.18.0.tar.xz
source root is node-v18.18.0
setting SOURCE_DATE_EPOCH to timestamp 1695014296 of file node-v18.18.0/vcbuild.bat
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/cqn0y2wklslppakf9zwrwm6c139mh9dj-disable-darwin-v8-system-instrumentation.patch
patching file tools/v8_gypfiles/features.gypi
applying patch /nix/store/z3xpyq84lw3ij13g0g3khcy136da1g7g-bypass-darwin-xcrun-node16.patch
patching file deps/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
applying patch /nix/store/cg9pf70w99aa7nbwm08kwchplb6rqshc-revert-arm64-pointer-auth.patch
patching file configure.py
Hunk #1 succeeded at 1291 (offset 55 lines).
applying patch /nix/store/889zczjmypfbn0lpkd0abcfkzwv8anz7-node-npm-build-npm-package-logic.patch
patching file deps/npm/node_modules/@npmcli/run-script/lib/set-path.js
patching file deps/npm/node_modules/pacote/lib/git.js
patching file deps/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js
Hunk #1 succeeded at 733 (offset -7 lines).
patching file deps/npm/node_modules/@npmcli/arborist/lib/arborist/load-actual.js
Hunk #1 succeeded at 135 with fuzz 1 (offset -12 lines).
applying patch /nix/store/1sdhl2qrslipa15h1ngj55j6nbkw2qfz-trap-handler-backport.patch
patching file deps/v8/src/trap-handler/handler-inside-posix.cc
patching file deps/v8/src/trap-handler/handler-inside-win.cc
patching file deps/v8/src/trap-handler/handler-outside-simulator.cc
chmod: cannot access './gyp-mac-tool': No such file or directory
/nix/store/zv9jfmqy3lwknq5y3mxhp99r9n50ykjl-stdenv-darwin/setup: line 153: pop_var_context: head of shell_variables not a function context
```

...the key part of which seems to be "chmod: cannot access './gyp-mac-tool': No such file or directory".
