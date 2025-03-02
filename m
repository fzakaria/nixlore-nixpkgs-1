From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: 5.5.9 -> 5.5.10
Date: Sun, 02 Mar 2025 16:42:15 +0000
Message-ID: <385002.c2692809726@nixpkgs.nixlore.dev>
In-Reply-To: <385002@nixpkgs.nixlore.dev>
References: <385002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385002#issuecomment-2692809726
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385002`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miru

ldd yields a lot of linking errors, could you look into it?
```
$ fd --no-ignore --hidden -L . result* --type f -x bash -c 'ldd "{}" >&/dev/null && ( ldd "{}" | grep -q " not found"  ) && ( echo "{}" ; ldd "{}" | grep " not found" )'
result/lib/libnotify.so.4
        libgdk_pixbuf-2.0.so.0 => not found
        libgio-2.0.so.0 => not found
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
result/lib/libXtst.so.6
        libX11.so.6 => not found
        libXext.so.6 => not found
result/lib/libappindicator.so.1
        libindicator.so.7 => not found
        libdbusmenu-gtk.so.4 => not found
        libdbusmenu-glib.so.4 => not found
        libgtk-x11-2.0.so.0 => not found
        libgio-2.0.so.0 => not found
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
result/lib/libXss.so.1
        libX11.so.6 => not found
        libXext.so.6 => not found
result/lib/libindicator.so.7
        libgtk-x11-2.0.so.0 => not found
        libgdk_pixbuf-2.0.so.0 => not found
        libgmodule-2.0.so.0 => not found
        libgio-2.0.so.0 => not found
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
result/lib/libgconf-2.so.4
        libgmodule-2.0.so.0 => not found
        libdbus-glib-1.so.2 => not found
        libdbus-1.so.3 => not found
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
result/share/lib/miru/resources/app.asar.unpacked/node_modules/utp-native/prebuilds/linux-x64/node.napi.node
        libstdc++.so.6 => not found
ldd: warning: you do not have execution permission for `result/share/lib/miru/resources/app.asar.unpacked/node_modules/utp-native/prebuilds/linux-x64/node.napi.node'
ldd: warning: you do not have execution permission for `result/share/lib/miru/resources/app.asar.unpacked/node_modules/utp-native/prebuilds/linux-x64/node.napi.node'
results/miru-x86_64-linux/lib/libappindicator.so.1
        libindicator.so.7 => not found
        libdbusmenu-gtk.so.4 => not found
        libdbusmenu-glib.so.4 => not found
        libgtk-x11-2.0.so.0 => not found
        libgio-2.0.so.0 => not found
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libappindicator.so.1'
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libappindicator.so.1'
results/miru-x86_64-linux/lib/libXss.so.1
        libX11.so.6 => not found
        libXext.so.6 => not found
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libXss.so.1'
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libXss.so.1'
results/miru-x86_64-linux/lib/libnotify.so.4
        libgdk_pixbuf-2.0.so.0 => not found
        libgio-2.0.so.0 => not found
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libnotify.so.4'
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libnotify.so.4'
results/miru-x86_64-linux/lib/libindicator.so.7
        libgtk-x11-2.0.so.0 => not found
        libgdk_pixbuf-2.0.so.0 => not found
        libgmodule-2.0.so.0 => not found
        libgio-2.0.so.0 => not found
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libindicator.so.7'
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libindicator.so.7'
results/miru-x86_64-linux/lib/libXtst.so.6
        libX11.so.6 => not found
        libXext.so.6 => not found
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libXtst.so.6'
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libXtst.so.6'
results/miru-x86_64-linux/lib/libgconf-2.so.4
        libgmodule-2.0.so.0 => not found
        libdbus-glib-1.so.2 => not found
        libdbus-1.so.3 => not found
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libgconf-2.so.4'
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/lib/libgconf-2.so.4'
results/miru-x86_64-linux/share/lib/miru/resources/app.asar.unpacked/node_modules/utp-native/prebuilds/linux-x64/node.napi.node
        libstdc++.so.6 => not found
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/share/lib/miru/resources/app.asar.unpacked/node_modules/utp-native/prebuilds/linux-x64/node.napi.node'
ldd: warning: you do not have execution permission for `results/miru-x86_64-linux/share/lib/miru/resources/app.asar.unpacked/node_modules/utp-native/prebuilds/linux-x64/node.napi.node'
```
