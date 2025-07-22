From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authentik,authentik.outposts.{ldap,radius,proxy}: 2025.4.1 -> 2024.6.4
Date: Tue, 22 Jul 2025 17:19:38 +0000
Message-ID: <424713.c3103949375@nixpkgs.nixlore.dev>
In-Reply-To: <424713@nixpkgs.nixlore.dev>
References: <424713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424713#issuecomment-3103949375
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The npm deps are just very messy and could be cleaned up

```
1.1G	/nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4 # x86_64-linux
142M	/nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4 # aarch64-linux
```

```
❯ diff -r /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4 /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/.bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/.bin/esbuild differ
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@esbuild: linux-arm64
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@esbuild: linux-x64
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/esbuild/bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/esbuild/bin/esbuild differ
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4: esbuild-linux-64
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4: esbuild-linux-arm64
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@napi-rs: nice-linux-arm64-gnu
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@napi-rs: nice-linux-arm64-musl
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@napi-rs: nice-linux-x64-gnu
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@napi-rs: nice-linux-x64-musl
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@originjs/vite-plugin-commonjs/node_modules/.bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@originjs/vite-plugin-commonjs/node_modules/.bin/esbuild differ
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@originjs/vite-plugin-commonjs/node_modules/esbuild/bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@originjs/vite-plugin-commonjs/node_modules/esbuild/bin/esbuild differ
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@oxc-resolver: binding-linux-arm64-gnu
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@oxc-resolver: binding-linux-arm64-musl
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@oxc-resolver: binding-linux-x64-gnu
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@oxc-resolver: binding-linux-x64-musl
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@rollup: rollup-linux-arm64-gnu
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@rollup: rollup-linux-arm64-musl
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@rollup: rollup-linux-x64-gnu
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@rollup: rollup-linux-x64-musl
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@swc: core-linux-arm64-gnu
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@swc: core-linux-arm64-musl
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@swc: core-linux-x64-gnu
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@swc: core-linux-x64-musl
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/tsx/node_modules/.bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/tsx/node_modules/.bin/esbuild differ
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/tsx/node_modules/@esbuild: linux-arm64
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/tsx/node_modules/@esbuild: linux-x64
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/tsx/node_modules/esbuild/bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/tsx/node_modules/esbuild/bin/esbuild differ
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/vite/node_modules/.bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/vite/node_modules/.bin/esbuild differ
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/vite/node_modules/@esbuild: linux-arm64
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/vite/node_modules/@esbuild: linux-x64
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/vite/node_modules/esbuild/bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/vite/node_modules/esbuild/bin/esbuild differ
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@wdio/browser-runner/node_modules/.bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@wdio/browser-runner/node_modules/.bin/esbuild differ
Only in /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@wdio/browser-runner/node_modules/@esbuild: linux-arm64
Only in /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@wdio/browser-runner/node_modules/@esbuild: linux-x64
Binary files /nix/store/k19inzgmsxvqzwfb1q4kjp9pmbfrm2hv-authentik-webui-deps-2025.6.4/@wdio/browser-runner/node_modules/esbuild/bin/esbuild and /nix/store/hsck54n0igwsslgkfbblnz99nj488ibs-authentik-webui-deps-2025.6.4/@wdio/browser-runner/node_modules/esbuild/bin/esbuild differ
