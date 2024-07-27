From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sat, 27 Jul 2024 11:39:17 +0000
Message-ID: <324127.c2254124462@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2254124462
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That should not be the case. There's no `patchelf`ing going on here.

Ah yes indeed, I misinterpreted the output of `ldd`. It's the same file regardless of the OS.

> If we're downloading binaries, this should also be tagged with the appropriate `sourceProvenance`.

I hope this won't be necessary as `sharp` [supports](https://sharp.pixelplumbing.com/install#building-from-source) building from the system `vips`. While investigating ad-hoc I noticed that it silently fails to build from source unless `node-gyp` and `node-addon-api` are installed before running `npm install sharp`. I suspect that the latter not being present as `buildInput` causing the issue, although as I haven't managed to package it I can't really be sure.

But when it is, then there will be a `./node_modules/sharp/src/build/Release/sharp-linux-x64.node` file which is linked against the provided `vips`.  It still embedds the prebuilt `./node_modules/@img/sharp-libvips-linux-x64/lib/libvips-cpp.so.42` for some reason but it has less priority so we should be able to delete it (and maybe the whole of `./node_modules/sharp/src/build/Release/sharp-linux-x64.node` as [upstream does](https://github.com/immich-app/immich/blob/c037a8b8fa6adfc4cd822ce213cf01f64e6b100f/server/Dockerfile#L10).
