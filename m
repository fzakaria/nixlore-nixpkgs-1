From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Sun, 10 Mar 2024 04:51:59 +0000
Message-ID: <291339.c1987088766@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-1987088766
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 2209d11fd8b1055e0bfa62e39a1d2cc631230889 + 016a02c7e7f3837e72d494c67251fc27606d089f + 14436ce5624723242d786c7b45debd680582894f, all gnome-maps tests pass for me

https://github.com/NixOS/nixpkgs/assets/20080233/d6b9e10e-f981-439f-a90f-e1c20157ddf5

**Note that gobject-introspection 1.79 no longer installs GLib introspection data** (instead this is provided by GLib itself), this causes some build failures like libical and libsecret because their test overrides `GI_TYPELIB_PATH`, or `GI_TYPELIB_PATH` is not properly set (I would expect `gobject-introspection`'s setup-hook doing this). It is unclear how many breakages this will cause yet.

---

Related: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2049784712

Here are some of the fixes related to this change in this PR:

- 620991b7effdec4e3982c561ab22d273de609941 ayatana-indicator-messages: Don't reset GI_TYPELIB_PATH
- 70aad6355668cf5750c01cc51ec176c1ba106768 libsecret: Use env.prepend() for test environment setup
- 9719df6297b9f2d6857ccb07096caa420ce23f64 xdg-desktop-portal: Add missing gobject-introspection
- 8de37dce4c37d20f52379975d77bf638d6b42d95 libical: Fix typo in test env setup
- 10a97295a20294191bb3ae0c1b3bf4ad0fc7103a python3Packages.python-dbusmock: Add missing gobject-introspection
