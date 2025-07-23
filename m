From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronucleus: fix darwin build
Date: Wed, 23 Jul 2025 05:48:25 +0000
Message-ID: <423518.c3105821989@nixpkgs.nixlore.dev>
In-Reply-To: <423518@nixpkgs.nixlore.dev>
References: <423518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423518#issuecomment-3105821989
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423518`
Commit: `91ec8ec282dd0726bfc836e8fcba807ed0104682`

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- elf2nucleus
- micronucleus

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- elf2nucleus
- micronucleus

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- elf2nucleus
- micronucleus

---

Error logs: `x86_64-darwin`

micronucleus
<pre>  "_usb_close", referenced from:
      _micronucleus_eraseFlash in micronucleus_lib.o
  "_usb_control_msg", referenced from:
      _micronucleus_connect in micronucleus_lib.o
      _micronucleus_eraseFlash in micronucleus_lib.o
      _micronucleus_writeFlash in micronucleus_lib.o
      _micronucleus_startApp in micronucleus_lib.o
  "_usb_find_busses", referenced from:
      _micronucleus_connect in micronucleus_lib.o
  "_usb_find_devices", referenced from:
      _micronucleus_connect in micronucleus_lib.o
  "_usb_get_busses", referenced from:
      _micronucleus_connect in micronucleus_lib.o
  "_usb_init", referenced from:
      _micronucleus_connect in micronucleus_lib.o
  "_usb_open", referenced from:
      _micronucleus_connect in micronucleus_lib.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:76: micronucleus] Error 1</pre>

---

Error logs: `aarch64-darwin`

micronucleus
<pre>  "_usb_close", referenced from:
      _micronucleus_eraseFlash in micronucleus_lib.o
  "_usb_control_msg", referenced from:
      _micronucleus_connect in micronucleus_lib.o
      _micronucleus_eraseFlash in micronucleus_lib.o
      _micronucleus_writeFlash in micronucleus_lib.o
      _micronucleus_startApp in micronucleus_lib.o
  "_usb_find_busses", referenced from:
      _micronucleus_connect in micronucleus_lib.o
  "_usb_find_devices", referenced from:
      _micronucleus_connect in micronucleus_lib.o
  "_usb_get_busses", referenced from:
      _micronucleus_connect in micronucleus_lib.o
  "_usb_init", referenced from:
      _micronucleus_connect in micronucleus_lib.o
  "_usb_open", referenced from:
      _micronucleus_connect in micronucleus_lib.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:76: micronucleus] Error 1</pre>
