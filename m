From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxGTK depends on deprecated libsoup 2
Date: Tue, 31 Dec 2024 16:22:17 +0000
Message-ID: <369710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wxGTK32` depends on `libsoup_2_4` through `webkitgtk_4_0`:

https://github.com/NixOS/nixpkgs/blob/b4801729f1a1acb33d74b413c1cb0ced0837fb78/pkgs/development/libraries/wxwidgets/wxGTK32.nix#L83

libsoup 2 is deprecated and we [want to remove it](https://github.com/NixOS/nixpkgs/issues/360897).

There is a not yet released [upstream patch](https://github.com/wxWidgets/wxWidgets/commit/1b8664426603376b68f8ca3c54de97ec630e5940) allowing to link against `webkitgtk_4_1`  (the same API as `webkitgtk_4_0`, just linked against `libsoup_3` instead of `libsoup_2`). Unfortunately, the way C symbols generally work does not allow having multiple versions of the same library linked so we cannot just switch `webkitgtk_4_0` for `webkitgtk_4_1`. We also need to ensure that `libsoup_2_4` is switched to `libsoup_3` in all (transitive) dependencies.

According to `comm -12 <(rg -l 'wxGTK32|wxGTK\b' | sort) <(rg -l 'libsoup' | sort)`, the `radiotray-ng` is the only derivation that mentions `libsoup`, but it only uses it through GStreamer, which supports [libsoup 3](https://github.com/NixOS/nixpkgs/pull/276408). So it might not be that painful – I assume `libsoup` being pulled in by some transitive dependency is quite unlikely since `libsoup` is mostly used by apps relying on GNOME platform and those do not tend to use GTK directly, not wxWidgets.

cc wxGTK maintainers: @tfmoraes

We also patch `bambu-studio` and `orca-slicer` to use link against `webkitgtk_4_0` but that should probably be easily replaceable with `webkitgtk_4_1`.

https://github.com/NixOS/nixpkgs/blob/5a864f82006d6820cafb35ef6ba7f48ebf936830/pkgs/by-name/ba/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch#L26
https://github.com/NixOS/nixpkgs/blob/5a864f82006d6820cafb35ef6ba7f48ebf936830/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch#L26

cc slicer maintainers: @zhaofengli, @dsluijk, @ovlach, @pinpox

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369710
