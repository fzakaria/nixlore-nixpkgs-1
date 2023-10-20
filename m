From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Fri, 20 Oct 2023 10:50:54 +0000
Message-ID: <261820.c1772518861@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1772518861
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `gyp-mac-tool` is generated at https://github.com/nodejs/gyp-next/blob/d1355e3266c9c9a7e63fa56011b8d6d4174744af/pylib/gyp/common.py#L456-L491
   It inserts some code after the shebang line, but otherwise copies `mac_tool.py` as-is. Note that shebang uses `/usr/bin/env`, which does not exist in sandboxed Nix builds. We can either
   1. Replace shebang with the result of [shutil.which](https://docs.python.org/3.12/library/shutil.html#shutil.which).
   2. Replace all `./gyp-”name”-tool` tool invocations with `python3 gyp-“name”-tool` in generated Make and ninja configurations.
2. Add `python` to `buildInputs` and (note `--host` instead of `--build`)
   ```
   patchShebangs --host deps/npm/node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py
   ```
   This is a bit unfortunate, since there is no reason Node.js should depend on Python at runtime.

I’m more in favor of 1.ii option, that is, explicitly invoking python3 interpreter in the generated build configuration. The behavior should be identical to `#!/usr/bin/env`, except that PATH lookup is done before executing the tool.
