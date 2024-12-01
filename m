From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Removing libsoup 2.4
Date: Sun, 01 Dec 2024 22:53:15 +0000
Message-ID: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libsoup [2.4 ABI branch](https://gitlab.gnome.org/GNOME/libsoup/-/commits/libsoup-2-74/?ref_type=heads) has been unsupported for a while now and security issues are [popping up](https://github.com/NixOS/nixpkgs/pull/360878). We should work on getting rid of it.

# Plan

1. :heavy_check_mark:  Rename `libsoup` to `libsoup_2_4`.

2. Walk though the packages still using the old version and replace it where possible.

    The problematic part is that in general, a program can only load one of the libraries or there will be symbol conflicts. So we need to make sure to replace it at the same time for all 

    - [x] `dino` – supports libsoup 3 but also uses `libnice`, which transitively depends on old libsoup
    - [x] networkmanager: unused https://github.com/NixOS/nixpkgs/pull/395311
    - [x] `inkscape` – does not appear to be used
    - [ ] `libnice` – depends on 2.4 through `gnupg-igd-1_0`, there is a [stale MR](https://gitlab.freedesktop.org/libnice/libnice/-/merge_requests/255) to bump so we might need to use libsoup do it locally like [Arch does](https://gitlab.archlinux.org/archlinux/packaging/packages/libnice/-/blob/77af8d1ab1202c76fdddb21dffe7d8320d783a82/PKGBUILD#L40)
    - [x] `wxGTK32` pulls libsoup 2 through `webkitgtk_4_0` (https://github.com/NixOS/nixpkgs/issues/369710)

3. Attempt to upgrade packages stuck with the old version upstream.

4. After a while, remove the stuck packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360897
