From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpauth: 2.4.1 -> 2.4.6
Date: Mon, 20 Oct 2025 11:01:20 +0000
Message-ID: <375472.c3421595833@nixpkgs.nixlore.dev>
In-Reply-To: <375472@nixpkgs.nixlore.dev>
References: <375472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375472#issuecomment-3421595833
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#453468 is merged, so this will update `gpclient` at the same time. Build results for both updates: The linux builds for gpclient are now failing.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375472`
Commit: `f636763850bb07e4d69669848858a50d46db1373`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gpclient

  :white_check_mark: 1 package built:

- gpauth

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gpclient

  :white_check_mark: 1 package built:

- gpauth

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- gpauth
- gpclient

---

Error logs: `x86_64-linux`

gpclient
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/vy73fqnydqw3knhxpbnx009jrkmjd4xx-openconnect-9.12-unstable-2025-01-14-dev/lib/pkgconfig:/nix/store/cz9k6nhxjppa1kmyf5npd0g;

  The system library `gobject-2.0` required by crate `gobject-sys` was not found.
  The file `gobject-2.0.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/vy73fqnydqw3knhxpbnx009jrkmjd4xx-openconnect-9.12-unstable-2025-01-14-dev/lib/pkgconfig
      - /nix/store/cz9k6nhxjppa1kmyf5npd0g8l89xzilw-openssl-3.5.2-dev/lib/pkgconfig

  HINT: you may need to install a package such as gobject-2.0, gobject-2.0-dev or gobject-2.0-devel.
</pre>

---

Error logs: `aarch64-linux`

gpclient
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/rx94mk1ngzk9x8fxwcv86jx9wf8jkmna-openconnect-9.12-unstable-2025-01-14-dev/lib/pkgconfig:/nix/store/ch4i86pqg8v5zcyg8ci728j;

  The system library `glib-2.0` required by crate `glib-sys` was not found.
  The file `glib-2.0.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/rx94mk1ngzk9x8fxwcv86jx9wf8jkmna-openconnect-9.12-unstable-2025-01-14-dev/lib/pkgconfig
      - /nix/store/ch4i86pqg8v5zcyg8ci728jxbhyvmhvi-openssl-3.5.2-dev/lib/pkgconfig

  HINT: you may need to install a package such as glib-2.0, glib-2.0-dev or glib-2.0-devel.

warning: build failed, waiting for other jobs to finish...</pre>
