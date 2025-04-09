From: "marie-bnl" <marie-bnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Wed, 09 Apr 2025 17:40:33 +0000
Message-ID: <374068.c2790486533@nixpkgs.nixlore.dev>
In-Reply-To: <374068@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#issuecomment-2790486533
X-GitHub-Login: marie-bnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following dshatz's instructions, it yields the following error (on both commits).

```
warning: updating lock file '/dotfiles/flake.lock':
• Updated input 'nixpkgs-bitwarden':
    'github:nixos/nixpkgs/6fd0382c80e18f0883709fb5a6bf9f40bc671a62?narHash=sha256-HENAJJESMpPradYjGGgEaRH3gLyB4CeRtjPLe/8bzzA%3D' (2025-01-15)
  → 'github:nixos/nixpkgs/f7bae0c98eefa6cfedfe1f32d0439aaacecd2246?narHash=sha256-QFybfMyUTuCOXmXZI%2BUD3EvBIfJjM8hG9IGXcf9Q9Yg%3D' (2025-01-15)
error: builder for '/nix/store/xbw05pfxb4826daajmv9vhd2gkawgf0f-bitwarden-desktop-2024.12.0.drv' failed with exit code 1;
       last 25 log lines:
       > [Rend] [BABEL] Note: The code generator has deoptimised the styling of /build/source/node_modules/zxcvbn/lib/frequency_lists.js as it exceeds the max of 500KB.
       > [Rend] npm error Lifecycle script `build:renderer` failed with error:
       > [Rend] npm error code 1
       > [Rend] npm error path /build/source/apps/desktop
       > [Rend] npm error workspace @bitwarden/desktop@2024.12.0
       > [Rend] npm error location /build/source/apps/desktop
       > [Rend] npm error command failed
       > [Rend] npm error command sh -c cross-env NODE_ENV=production webpack --config webpack.renderer.js
       > [Rend] npm run build:renderer exited with code 1
       > npm error Lifecycle script `build` failed with error:
       > npm error code 1
       > npm error path /build/source/apps/desktop
       > npm error workspace @bitwarden/desktop@2024.12.0
       > npm error location /build/source/apps/desktop
       > npm error command failed
       > npm error command sh -c concurrently -n Main,Rend,Prel -c yellow,cyan "npm run build:main" "npm run build:renderer" "npm run build:preload"
       >
       > ERROR: `npm build` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (build) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run 'nix log /nix/store/xbw05pfxb4826daajmv9vhd2gkawgf0f-bitwarden-desktop-2024.12.0.drv'.
error: 1 dependencies of derivation '/nix/store/sv8yr24rkzsxznzxwqkkfcldisqjiq1x-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j08mnz72w9r2s0a0mzyjrydhhapznk6p-mozilla-native-messaging-hosts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/43qrmvnj29ippjzbhzhba994kc28r40a-home-manager-generation.drv' failed to build
```
