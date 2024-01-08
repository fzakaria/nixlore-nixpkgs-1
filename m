From: "hariroshan" <hariroshan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parcel fails to build on NixOS 23.11 channel
Date: Mon, 08 Jan 2024 05:50:17 +0000
Message-ID: <278462.c1880419394@nixpkgs.nixlore.dev>
In-Reply-To: <278462@nixpkgs.nixlore.dev>
References: <278462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278462#issuecomment-1880419394
X-GitHub-Login: hariroshan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaving the answer here for webpack, but it applies to all the node packages.
If you are using `node2nix`, check if it prints the following or similar logs

```command
WARNING: cannot pinpoint dependency: @swc/core-darwin-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-win32-x64-msvc, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-linux-x64-gnu, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-linux-x64-musl, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-win32-ia32-msvc, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-linux-arm-gnueabihf, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-linux-arm64-gnu, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-darwin-arm64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-linux-arm64-musl, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @swc/core-win32-arm64-msvc, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/@swc/core
WARNING: cannot pinpoint dependency: @pkgjs/parseargs, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/jackspeak
WARNING: cannot pinpoint dependency: lightningcss-darwin-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: lightningcss-linux-x64-gnu, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: lightningcss-win32-x64-msvc, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: lightningcss-darwin-arm64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: lightningcss-linux-arm64-gnu, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: lightningcss-linux-arm-gnueabihf, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: lightningcss-linux-arm64-musl, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: lightningcss-linux-x64-musl, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: lightningcss-freebsd-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/lightningcss
WARNING: cannot pinpoint dependency: @img/sharp-darwin-arm64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-darwin-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-libvips-darwin-arm64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-libvips-darwin-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-libvips-linux-arm, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-libvips-linux-arm64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-libvips-linux-s390x, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-libvips-linux-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-libvips-linuxmusl-arm64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-libvips-linuxmusl-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-linux-arm, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-linux-arm64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-linux-s390x, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-linux-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-linuxmusl-arm64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-linuxmusl-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-wasm32, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-win32-ia32, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
WARNING: cannot pinpoint dependency: @img/sharp-win32-x64, context: /nix/store/rs4icancqvmxmapymbpy4wqhq9c2jcyb-node-dependencies-chatstrike-1.0.0/chatstrike/node_modules/sharp
```

This means it couldn't find the correct version on the package. To solve this, look for `optionalDependencies` in the `package-lock.json`, copy the correct versions of the packages to the `package.json` and run `node2nix`.

Ensure such warnings never occur while nix is building.
