From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ostree: 2024.10 -> 2025.2
Date: Sat, 04 May 2024 19:03:52 +0000
Message-ID: <302813.c2094348713@nixpkgs.nixlore.dev>
In-Reply-To: <302813@nixpkgs.nixlore.dev>
References: <302813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302813#issuecomment-2094348713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the installed test here are another victim of GLib bindings no longer being shipped with gobject-introspection (https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2081520383)

```
machine # (gjs:1011): Gjs-CRITICAL **: 14:10:57.122: JS ERROR: Error: Requiring GLib, version 2.0: Typelib file for namespace 'GLib', version '2.0' not found
machine # @/nix/store/5aa80dh2fqn2dx2rndhnl8s3qmdwsm70-ostree-2024.5-installedTests/libexec/installed-tests/libostree/.test-sysroot.js-wrapped:20:14
machine # 
machine # 
machine # (gjs:1011): Gjs-CRITICAL **: 14:10:57.124: Script /nix/store/5aa80dh2fqn2dx2rndhnl8s3qmdwsm70-ostree-2024.5-installedTests/libexec/installed-tests/libostree/.test-sysroot.js-wrapped threw an exception
machine # [   10.597580] gnome-desktop-testing-runner[679]: FAIL: libostree/test-sysroot.js.test (Child process exited with code 1)
```
