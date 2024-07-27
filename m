From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sat, 27 Jul 2024 00:03:18 +0000
Message-ID: <324127.c2253661792@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2253661792
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice share, this motivated me to dig a bit more.

So in the Docker setup [they indeed add the `-Dtiff=disable` flag](https://github.com/immich-app/base-images/blob/main/server/bin/build-libvips.sh#L11). I thought it would be a simple matter of overriding `vips` with that flag, however it doesn't cut it. It seems that the `vips` in `buildInputs` doesn't get used at all. The `./node_modules/@img/sharp-libvips-linux-x64/lib/libvips-cpp.so.42` appears in the `immich` derivation regardless if it's included or not. Its `ldd` output is very small, which makes me think this is the default library included in the `sharp` npm package, just `patchelf`-ed.

I managed to make it work by adding the below instructions to the derivation but surely there must be a better way to make `sharp` use the provided `vips`.

```bash
rm $out/node_modules/@img/sharp-libvips-linux-x64/lib/libvips-cpp.so.42
ln -s ${vips.out}/lib/libvips-cpp.so.42.17.2 $out/node_modules/@img/sharp-libvips-linux-x64/lib/libvips-cpp.so.42
```
